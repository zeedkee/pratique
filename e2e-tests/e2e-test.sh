#!/bin/bash
BASE="http://localhost:8090"
PASS=0
FAIL=0

assert_status() {
  local description="$1"
  local expected="$2"
  local actual="$3"
  if [ "$actual" -eq "$expected" ]; then
    echo "✓ $description"
    PASS=$((PASS + 1))
  else
    echo "✗ $description (expected $expected, got $actual)"
    FAIL=$((FAIL + 1))
  fi
}

echo "=== Boutique E2E API Tests ==="
echo ""

# Test 1: List categories
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$BASE/api/categories")
assert_status "GET /api/categories returns 200" 200 "$STATUS"

# Test 2: Get single category
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$BASE/api/categories/1")
assert_status "GET /api/categories/1 returns 200" 200 "$STATUS"

# Test 3: List all products
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$BASE/api/produits")
assert_status "GET /api/produits returns 200" 200 "$STATUS"

# Test 4: Filter products by category
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$BASE/api/produits?categorieId=1")
assert_status "GET /api/produits?categorieId=1 returns 200" 200 "$STATUS"

# Test 5: Get single product
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$BASE/api/produits/1")
assert_status "GET /api/produits/1 returns 200" 200 "$STATUS"

# Test 6: Submit a review for product 1
STATUS=$(curl -s -o /dev/null -w "%{http_code}" -X POST "$BASE/api/avis" \
  -H "Content-Type: application/json" \
  -d '{"produitId":1,"auteur":"E2E Tester","commentaire":"Test automatisé","note":4}')
assert_status "POST /api/avis (valid product) returns 201" 201 "$STATUS"

# Test 7: Get reviews for product 1
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$BASE/api/avis/1")
assert_status "GET /api/avis/1 returns 200" 200 "$STATUS"

# Test 8: 404 for non-existent product
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$BASE/api/produits/99999")
assert_status "GET /api/produits/99999 returns 404" 404 "$STATUS"

# Test 9: Error when reviewing non-existent product
STATUS=$(curl -s -o /dev/null -w "%{http_code}" -X POST "$BASE/api/avis" \
  -H "Content-Type: application/json" \
  -d '{"produitId":99999,"auteur":"Test","commentaire":"Should fail","note":3}')
assert_status "POST /api/avis (invalid product) returns 404" 404 "$STATUS"

echo ""
echo "=== Results: $PASS passed, $FAIL failed ==="