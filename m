Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925149;
	b=ItUZyk3SvXSs2/ZJrutiGsaMeJ2b6aVJikx+SLuJmvPtkeeePt30u08kM+CgGIvbpw5V
	 2CQtz0tFabZfSlnLgQihKr1lOVsAQy9bivga/j1+eMorO1BQomCYDssdA+e4idAkYGpS5
	 0ZHe60oTFQa9oYFJhHVPS3q14nvs58JSj4DHr+WvzZXXfYXlNUZwEyYm/YehB0NgFf8PO
	 cLavtkdpxMEwO4v1bNfEvS+deAQc3S91cXopYEvNSrQNeASN6pvRPEkhqzoNTf8tLEQPV
	 KS8aui9YfIYLAQ5lvwM949Z4EnrhAUvb0u+kVFcou99qncntprR0Z61eWcvL+6mpSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
	b=wwuHm4liKyfWt/HfvMS22d53lLuWKp3NKlxqchORFKQY+G4UZS0Bx4+74Zme4o/+dX67
	 uLO3Q+I95F8ezsd0VCdEyI/AuJi/B3nCTKizgQAAHBMOihRa2AXaNTmC/Z3iMkEyPVmub
	 +If4W79FrlI3cSaWVcOXVdsRyHI30vK+rve+vt0CxvipJY5LD3FbKgx/i8fqyfGj8qfOa
	 grRUdaqZhTHq2s1Rnz1H6gsQjIouG9wo46jnDXglEdUKbf3IDCgS+cDf0FpSd+dRLK1dq
	 +fcOoWOfM2QUQYRSgUE0XBqyiru+QLEcJBYTulhoZvyLLReIjvxeTOk6D1k1s++FaLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gNe1knKk;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03562606A6A4
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 17:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03562606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gNe1knKk
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb66fc3aa6so720075e9.2
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 09:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925147; x=1797529947; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
        b=gNe1knKk4wy2T8MPqINUm51nfrWoUuuiidQUe6mJue9LZOrx4iDUAuxijIR9mY9EIG
         li+1/9/6D2BOd6Y6FjRf5iospeFKkRhYfX+F7XLO70F4nC1kT9Rxvvb0jv7fND2aD95o
         YiBshvLSCM0SZ7xQZTctGy8YC6kiq39SOBiz9+oaqrRG2Q3hR/zgq92jIE8xGkJq3+KG
         0UGAzTlxgSYgVG9rfk1zwi3q2+o/Pl9vJ+YlxzGJ/3gI4nulOGVbmBMNge3lN8y9Zbpb
         1xbxPXjYV5/jwxRZu9hA4iCRMXC/TG3ayZz9KfZKyhyNP+EoIwGCOPfp8swhmWSWXcyQ
         yQ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925147; x=1797529947;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
        b=bTimjncU8/VVlCHX1vkn33t0spFdxn4cZcMdVZpbly/Le1zlMqCPIgrPzzZ9Q22UQ1
         hQcD0Qg5wz0OOqcIt+ogFdihpZm+sYh2v0RkYlWROWCyn04UaQvzj1237b02jIt+KZiK
         9cm8B4fPOFfoJOLbpD1fCLFqCxo0uoct/Azgh0jcbJrBcFa948j9ZHi7FyXMduNQTwKB
         5yT6rflz06UqcN45Lexq6FcVng+hGCDA0ARq9H4MOSTotMMAqA1JO5fh1YCfV1IcetQw
         ohMghX7xpbGj64p+Ihr1q7mtlL+/GUMosD6BWpxgSSBmLqPwEzsCLrSmztDF55hzR7P2
         /ouQ==
X-Forwarded-Encrypted: i=1; AL+hErEXCOyyoZSube0/qjVA2MqZaV1exXSReLAFItcMw3PtR3CIpnaP0Wd2npQiSyFsCx7APEHvHA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+AGggly/bs6dyxIAAO9M96scQUq4L/k9zYPtDpxF1cYw0cYj89
	met7qIuoUr0a/uPo4qOduZpj4p4nL0MaLuVjkyTs1hG72N0CV1wuQ2VRiG0CmBgCV4o9AK/et0Z
	0v8Xg9WJ6Yim/TcZMHVOXqg==
X-Received: from wmbc19.prod.google.com ([2002:a7b:c013:0:b0:4a1:f1e1:c6d6])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:354b:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bc27a4e4c5mr1805045e9.29.1796925147338;
 Thu, 10 Dec 2026 09:52:27 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:04 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-5-vdonnefort@google.com>
Subject: [PATCH v4 4/9] dt-bindings: reserved-memory: Add lendable-dma-pool
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Add bindings for the "lendable-dma-pool" reserved-memory CMA pool, used
to dynamically unmap pages from the kernel direct map before lending
them to a secure world.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 .../reserved-memory/lendable-dma-pool.yaml    | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml

diff --git a/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml b/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
new file mode 100644
index 000000000000..6c9aef45eff2
--- /dev/null
+++ b/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/reserved-memory/lendable-dma-pool.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: /reserved-memory Lendable DMA Pool
+
+maintainers:
+  - Vincent Donnefort <vdonnefort@google.com>
+
+description: |
+  This indicates a region of memory meant to be used as a pool of DMA buffers
+  that can be dynamically unmapped from the kernel direct map (e.g. before
+  lending to a secure world such as via Arm FF-A).
+
+  On architectures where the direct map cannot be arbitrarily modified at
+  runtime (such as arm64 without rodata=on), the operating system ensures this
+  pool is mapped using last-level (PTE) page table entries.
+
+  The reusable property must be set, and no-map must not be set.
+
+allOf:
+  - $ref: reserved-memory.yaml
+
+properties:
+  compatible:
+    const: lendable-dma-pool
+
+  linux,cma-default:
+    type: boolean
+    description: >
+      If this property is present, then Linux will use the region for
+      the default pool of the contiguous memory allocator.
+
+  no-map: false
+
+required:
+  - compatible
+  - reusable
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    reserved-memory {
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+
+        linux,cma {
+            compatible = "lendable-dma-pool";
+            reusable;
+            size = <0x4000000>;
+            alignment = <0x200000>;
+            linux,cma-default;
+        };
+    };
-- 
2.56.1.987.g2ec0ab4260-goog

