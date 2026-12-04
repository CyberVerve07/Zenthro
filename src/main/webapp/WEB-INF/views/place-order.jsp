<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Zenthor - Shop &amp; Place Order</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/place-order" class="brand">
        <span class="brand-title">Zenthor</span>
        <span class="brand-sub">Explore <span>Plus</span></span>
    </a>

    <div class="nav-search">
        <input type="text" id="productSearchInput" placeholder="Search for products, electronics, fashion and more..." />
        <button type="button" id="productSearchBtn" title="Search">&#128269;</button>
    </div>

    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/place-order" class="active">Shop &amp; Order</a>
        <a href="${pageContext.request.contextPath}/track-order">Track Order</a>
    </div>
</nav>

<div class="category-bar" id="categoryBar">
    <button type="button" class="cat-chip active" data-category="ALL">All Products</button>
    <button type="button" class="cat-chip" data-category="Electronics">Electronics</button>
    <button type="button" class="cat-chip" data-category="Accessories">Accessories</button>
    <button type="button" class="cat-chip" data-category="Fashion">Fashion</button>
    <button type="button" class="cat-chip" data-category="Home">Home &amp; Living</button>
</div>

<main class="store-wrapper">
    <div class="hero-banner">
        <div>
            <h1>Zenthor Big Deals Store</h1>
            <p>Click any product to view details, or hit Buy Now to pre-fill your order and get an instant Order ID.</p>
        </div>
        <div class="hero-tag">Fast Order &amp; Live Status Tracking</div>
    </div>

    <div class="store-grid">
        <!-- Left: Clickable Product Showcase -->
        <section class="section-card">
            <div class="section-title">
                Featured Products
                <span id="productCountLabel">8 items</span>
            </div>

            <div class="products-grid" id="productsGrid">
                <div class="product-card" data-category="Electronics" data-name="Laptop"
                     data-price="₹54,990" data-mrp="₹69,990" data-off="21% off" data-rating="4.6"
                     data-reviews="2,340 Ratings" data-icon="&#128187;"
                     data-highlights="15.6-inch Full HD Anti-glare Display|16GB RAM &amp; 512GB NVMe SSD|Lightweight metal chassis with 9-hour battery">
                    <div>
                        <div class="product-thumb">&#128187;</div>
                        <div class="product-cat">Electronics</div>
                        <div class="product-name">Laptop</div>
                        <div class="product-meta">
                            <span class="rating-pill">4.6 &#9733;</span>
                            <span class="product-reviews">(2,340)</span>
                        </div>
                        <div class="product-price">₹54,990 <span class="mrp">₹69,990</span><span class="off">21% off</span></div>
                    </div>
                    <div class="card-actions">
                        <button type="button" class="btn-view">View</button>
                        <button type="button" class="btn-buy">Buy Now</button>
                    </div>
                </div>

                <div class="product-card" data-category="Electronics" data-name="Wireless Headphones"
                     data-price="₹2,499" data-mrp="₹4,999" data-off="50% off" data-rating="4.4"
                     data-reviews="5,120 Ratings" data-icon="&#127911;"
                     data-highlights="Active Noise Cancellation (ANC)|Up to 40 hours playback on a single charge|Bluetooth 5.3 with dual-device pairing">
                    <div>
                        <div class="product-thumb">&#127911;</div>
                        <div class="product-cat">Electronics</div>
                        <div class="product-name">Wireless Headphones</div>
                        <div class="product-meta">
                            <span class="rating-pill">4.4 &#9733;</span>
                            <span class="product-reviews">(5,120)</span>
                        </div>
                        <div class="product-price">₹2,499 <span class="mrp">₹4,999</span><span class="off">50% off</span></div>
                    </div>
                    <div class="card-actions">
                        <button type="button" class="btn-view">View</button>
                        <button type="button" class="btn-buy">Buy Now</button>
                    </div>
                </div>

                <div class="product-card" data-category="Electronics" data-name="Smartwatch Pro"
                     data-price="₹3,299" data-mrp="₹5,999" data-off="45% off" data-rating="4.3"
                     data-reviews="3,890 Ratings" data-icon="&#8986;"
                     data-highlights="1.43-inch AMOLED Always-On Display|Bluetooth Calling &amp; Heart Rate Monitor|IP68 Water &amp; Dust Resistant">
                    <div>
                        <div class="product-thumb">&#8986;</div>
                        <div class="product-cat">Electronics</div>
                        <div class="product-name">Smartwatch Pro</div>
                        <div class="product-meta">
                            <span class="rating-pill">4.3 &#9733;</span>
                            <span class="product-reviews">(3,890)</span>
                        </div>
                        <div class="product-price">₹3,299 <span class="mrp">₹5,999</span><span class="off">45% off</span></div>
                    </div>
                    <div class="card-actions">
                        <button type="button" class="btn-view">View</button>
                        <button type="button" class="btn-buy">Buy Now</button>
                    </div>
                </div>

                <div class="product-card" data-category="Accessories" data-name="Mechanical Keyboard"
                     data-price="₹2,899" data-mrp="₹4,499" data-off="36% off" data-rating="4.7"
                     data-reviews="1,450 Ratings" data-icon="&#9000;"
                     data-highlights="Tactile Hot-Swappable Mechanical Switches|Customizable RGB Backlight Modes|Detachable USB-C Braided Cable">
                    <div>
                        <div class="product-thumb">&#9000;</div>
                        <div class="product-cat">Accessories</div>
                        <div class="product-name">Mechanical Keyboard</div>
                        <div class="product-meta">
                            <span class="rating-pill">4.7 &#9733;</span>
                            <span class="product-reviews">(1,450)</span>
                        </div>
                        <div class="product-price">₹2,899 <span class="mrp">₹4,499</span><span class="off">36% off</span></div>
                    </div>
                    <div class="card-actions">
                        <button type="button" class="btn-view">View</button>
                        <button type="button" class="btn-buy">Buy Now</button>
                    </div>
                </div>

                <div class="product-card" data-category="Fashion" data-name="Running Shoes"
                     data-price="₹1,799" data-mrp="₹3,499" data-off="49% off" data-rating="4.2"
                     data-reviews="6,210 Ratings" data-icon="&#128095;"
                     data-highlights="Breathable Mesh Upper for All-Day Comfort|High-Grip EVA Cushioned Sole|Ultra-lightweight design for daily training">
                    <div>
                        <div class="product-thumb">&#128095;</div>
                        <div class="product-cat">Fashion</div>
                        <div class="product-name">Running Shoes</div>
                        <div class="product-meta">
                            <span class="rating-pill">4.2 &#9733;</span>
                            <span class="product-reviews">(6,210)</span>
                        </div>
                        <div class="product-price">₹1,799 <span class="mrp">₹3,499</span><span class="off">49% off</span></div>
                    </div>
                    <div class="card-actions">
                        <button type="button" class="btn-view">View</button>
                        <button type="button" class="btn-buy">Buy Now</button>
                    </div>
                </div>

                <div class="product-card" data-category="Accessories" data-name="Laptop Backpack"
                     data-price="₹1,199" data-mrp="₹2,499" data-off="52% off" data-rating="4.5"
                     data-reviews="4,080 Ratings" data-icon="&#127890;"
                     data-highlights="Fits up to 16-inch Laptops with Padded Sleeve|Water-Resistant Fabric &amp; Anti-Theft Pocket|Ergonomic Breathable Back Padding">
                    <div>
                        <div class="product-thumb">&#127890;</div>
                        <div class="product-cat">Accessories</div>
                        <div class="product-name">Laptop Backpack</div>
                        <div class="product-meta">
                            <span class="rating-pill">4.5 &#9733;</span>
                            <span class="product-reviews">(4,080)</span>
                        </div>
                        <div class="product-price">₹1,199 <span class="mrp">₹2,499</span><span class="off">52% off</span></div>
                    </div>
                    <div class="card-actions">
                        <button type="button" class="btn-view">View</button>
                        <button type="button" class="btn-buy">Buy Now</button>
                    </div>
                </div>

                <div class="product-card" data-category="Electronics" data-name="Bluetooth Speaker"
                     data-price="₹1,999" data-mrp="₹3,999" data-off="50% off" data-rating="4.4"
                     data-reviews="2,910 Ratings" data-icon="&#128266;"
                     data-highlights="20W Deep Bass Stereo Output|12-Hour Playtime with Type-C Fast Charge|Splashproof IPX5 Outdoor Design">
                    <div>
                        <div class="product-thumb">&#128266;</div>
                        <div class="product-cat">Electronics</div>
                        <div class="product-name">Bluetooth Speaker</div>
                        <div class="product-meta">
                            <span class="rating-pill">4.4 &#9733;</span>
                            <span class="product-reviews">(2,910)</span>
                        </div>
                        <div class="product-price">₹1,999 <span class="mrp">₹3,999</span><span class="off">50% off</span></div>
                    </div>
                    <div class="card-actions">
                        <button type="button" class="btn-view">View</button>
                        <button type="button" class="btn-buy">Buy Now</button>
                    </div>
                </div>

                <div class="product-card" data-category="Home" data-name="Espresso Coffee Maker"
                     data-price="₹4,499" data-mrp="₹6,999" data-off="36% off" data-rating="4.5"
                     data-reviews="980 Ratings" data-icon="&#9749;"
                     data-highlights="15-Bar High-Pressure Extraction Pump|Built-in Milk Frother Steam Wand|Removable 1.2L Transparent Water Tank">
                    <div>
                        <div class="product-thumb">&#9749;</div>
                        <div class="product-cat">Home &amp; Living</div>
                        <div class="product-name">Espresso Coffee Maker</div>
                        <div class="product-meta">
                            <span class="rating-pill">4.5 &#9733;</span>
                            <span class="product-reviews">(980)</span>
                        </div>
                        <div class="product-price">₹4,499 <span class="mrp">₹6,999</span><span class="off">36% off</span></div>
                    </div>
                    <div class="card-actions">
                        <button type="button" class="btn-view">View</button>
                        <button type="button" class="btn-buy">Buy Now</button>
                    </div>
                </div>
            </div>
        </section>

        <!-- Right: Order Placement Form -->
        <aside class="section-card checkout-card" id="orderFormSection">
            <div class="section-title">
                Place Order
                <span>Cash / Instant Order</span>
            </div>

            <div class="selected-banner" id="selectedProductBanner">
                Selected Product: <strong id="selectedProductLabel"></strong>
            </div>

            <c:if test="${not empty errorMessage}">
                <div class="alert alert-error">
                    <c:out value="${errorMessage}" />
                </div>
            </c:if>

            <div class="alert alert-error" id="clientError" style="display:none;"></div>

            <form id="placeOrderForm" action="${pageContext.request.contextPath}/place-order" method="post" novalidate>
                <div class="form-group">
                    <label for="customerName">Customer Name <span class="required">*</span></label>
                    <input type="text" id="customerName" name="customerName" maxlength="100"
                           placeholder="e.g. Rahul"
                           value="<c:out value='${order.customerName}'/>" required />
                </div>

                <div class="form-group">
                    <label for="mobileNumber">Mobile Number <span class="required">*</span></label>
                    <input type="text" id="mobileNumber" name="mobileNumber" maxlength="15"
                           placeholder="10 to 15 digits"
                           value="<c:out value='${order.mobileNumber}'/>" required />
                    <div class="field-hint">Digits only (10–15 characters)</div>
                </div>

                <div class="form-group">
                    <label for="productName">Product Name <span class="required">*</span></label>
                    <input type="text" id="productName" name="productName" maxlength="150"
                           placeholder="Click a product or type name"
                           value="<c:out value='${order.productName}'/>" required />
                </div>

                <div class="form-group">
                    <label for="quantity">Quantity <span class="required">*</span></label>
                    <input type="number" id="quantity" name="quantity" min="1"
                           value="<c:out value='${empty order.quantity ? 1 : order.quantity}'/>" required />
                </div>

                <div class="form-group">
                    <label for="deliveryAddress">Delivery Address <span class="required">*</span></label>
                    <textarea id="deliveryAddress" name="deliveryAddress" maxlength="500"
                              placeholder="House no, street, city, pincode" required><c:out value="${order.deliveryAddress}" /></textarea>
                </div>

                <button type="submit" class="btn btn-orange btn-block">PLACE ORDER NOW</button>
            </form>
        </aside>
    </div>
</main>

<!-- Product Quick-View Modal -->
<div class="modal-backdrop" id="productModal" aria-hidden="true">
    <div class="modal-box">
        <button type="button" class="modal-close" id="modalCloseBtn" aria-label="Close">&times;</button>
        <div class="modal-header">
            <div class="modal-icon" id="modalIcon"></div>
            <div>
                <div class="product-cat" id="modalCategory"></div>
                <h2 id="modalTitle" style="font-size:20px; margin-bottom:6px;"></h2>
                <div class="product-meta">
                    <span class="rating-pill" id="modalRating"></span>
                    <span class="product-reviews" id="modalReviews"></span>
                </div>
                <div class="product-price" id="modalPrice" style="margin-bottom:0;"></div>
            </div>
        </div>
        <strong style="font-size:13px;">Product Highlights:</strong>
        <ul class="modal-highlights" id="modalHighlights"></ul>
        <button type="button" class="btn btn-orange btn-block" id="modalBuyBtn">BUY NOW &amp; FILL ORDER FORM</button>
    </div>
</div>

<footer class="footer">
    &copy; 2026 Zenthor E-Commerce Order Placement &amp; Status Tracking System
</footer>

<script>
    (function () {
        const cards = Array.from(document.querySelectorAll(".product-card"));
        const catButtons = Array.from(document.querySelectorAll(".cat-chip"));
        const searchInput = document.getElementById("productSearchInput");
        const searchBtn = document.getElementById("productSearchBtn");
        const countLabel = document.getElementById("productCountLabel");

        const productInput = document.getElementById("productName");
        const banner = document.getElementById("selectedProductBanner");
        const bannerLabel = document.getElementById("selectedProductLabel");
        const orderSection = document.getElementById("orderFormSection");

        const modal = document.getElementById("productModal");
        const modalCloseBtn = document.getElementById("modalCloseBtn");
        const modalBuyBtn = document.getElementById("modalBuyBtn");
        let activeCategory = "ALL";
        let modalProductName = "";

        function filterProducts() {
            const query = searchInput.value.trim().toLowerCase();
            let visible = 0;
            cards.forEach(function (card) {
                const cat = card.dataset.category;
                const name = card.dataset.name.toLowerCase();
                const matchesCat = activeCategory === "ALL" || cat === activeCategory;
                const matchesQuery = !query || name.includes(query) || cat.toLowerCase().includes(query);
                const show = matchesCat && matchesQuery;
                card.style.display = show ? "flex" : "none";
                if (show) visible++;
            });
            countLabel.textContent = visible + (visible === 1 ? " item" : " items");
        }

        function selectProduct(name, cardElement) {
            cards.forEach(function (c) { c.classList.remove("selected"); });
            if (cardElement) {
                cardElement.classList.add("selected");
            }
            productInput.value = name;
            bannerLabel.textContent = name;
            banner.style.display = "block";
            orderSection.scrollIntoView({ behavior: "smooth", block: "nearest" });
            document.getElementById("customerName").focus();
        }

        function openModal(card) {
            modalProductName = card.dataset.name;
            document.getElementById("modalIcon").innerHTML = card.dataset.icon;
            document.getElementById("modalCategory").textContent = card.dataset.category;
            document.getElementById("modalTitle").textContent = card.dataset.name;
            document.getElementById("modalRating").innerHTML = card.dataset.rating + " &#9733;";
            document.getElementById("modalReviews").textContent = "(" + card.dataset.reviews + ")";
            document.getElementById("modalPrice").innerHTML =
                card.dataset.price + ' <span class="mrp">' + card.dataset.mrp + '</span><span class="off">' + card.dataset.off + "</span>";

            const list = document.getElementById("modalHighlights");
            list.innerHTML = "";
            card.dataset.highlights.split("|").forEach(function (item) {
                const li = document.createElement("li");
                li.textContent = item;
                list.appendChild(li);
            });
            modal.classList.add("open");
            modal.setAttribute("aria-hidden", "false");
        }

        function closeModal() {
            modal.classList.remove("open");
            modal.setAttribute("aria-hidden", "true");
        }

        catButtons.forEach(function (btn) {
            btn.addEventListener("click", function () {
                catButtons.forEach(function (b) { b.classList.remove("active"); });
                btn.classList.add("active");
                activeCategory = btn.dataset.category;
                filterProducts();
            });
        });

        searchInput.addEventListener("input", filterProducts);
        searchBtn.addEventListener("click", filterProducts);

        cards.forEach(function (card) {
            card.querySelector(".btn-view").addEventListener("click", function (e) {
                e.stopPropagation();
                openModal(card);
            });
            card.querySelector(".btn-buy").addEventListener("click", function (e) {
                e.stopPropagation();
                selectProduct(card.dataset.name, card);
            });
            card.addEventListener("click", function () {
                openModal(card);
            });
        });

        modalCloseBtn.addEventListener("click", closeModal);
        modal.addEventListener("click", function (e) {
            if (e.target === modal) closeModal();
        });
        modalBuyBtn.addEventListener("click", function () {
            const matched = cards.find(function (c) { return c.dataset.name === modalProductName; });
            closeModal();
            selectProduct(modalProductName, matched);
        });

        // Client-side form validation
        const form = document.getElementById("placeOrderForm");
        const errorBox = document.getElementById("clientError");
        form.addEventListener("submit", function (event) {
            const customerName = document.getElementById("customerName").value.trim();
            const mobileNumber = document.getElementById("mobileNumber").value.trim();
            const productName = productInput.value.trim();
            const quantity = parseInt(document.getElementById("quantity").value, 10);
            const deliveryAddress = document.getElementById("deliveryAddress").value.trim();

            let message = "";
            if (!customerName) {
                message = "Customer name is required.";
            } else if (!/^\d{10,15}$/.test(mobileNumber)) {
                message = "Mobile number must contain 10 to 15 digits.";
            } else if (!productName) {
                message = "Product name is required.";
            } else if (isNaN(quantity) || quantity <= 0) {
                message = "Quantity must be greater than zero.";
            } else if (!deliveryAddress) {
                message = "Delivery address is required.";
            }

            if (message) {
                event.preventDefault();
                errorBox.textContent = message;
                errorBox.style.display = "block";
            } else {
                errorBox.style.display = "none";
            }
        });
    })();
</script>
</body>
</html>
