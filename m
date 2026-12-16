Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449419;
	b=rJCKaDQZDq7cLBF9X8PVaFUFfLCo1SBJ6mSCTk97Zzqp7ns7Q+pY3tepgBshurvoVzPI
	 5P5JX1xujudK7Z+IaLU2ktgv1Rw3yDpr6HEiF4DRME2nBRnx0FiW/e6J6mCB8dnP1TyxW
	 QMZalbWqQE7xXACnLQGUtq0Bo1oc5dAQPaJSUdJ9z3wIBbDX5aiL5j+v4Pf/q179LXlA9
	 IlTZhRiQpqeX4ABxbQu6NwRahZX4N5OA4ja8H6l6Z9PKvdd5g1ZsgbmeQsRE+/9VMkE3F
	 n+Aaef7eSF4FAOJ813iAMsatwYiCeIgGNJR5DF4qoGNRjKHwvBzHWj3/YYydS5TnZvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=/9YLi6MqQ45LvDfzocWz+etLe++VfM6ketS+dTNAj9g=;
	b=4+SsvZB6uLy9hyyMBjbXa2HBijCn3+y0P3TCkr97izI+MKuwAsPQkoVw3cpAT1epX/C0
	 WtWSNpyN3BdzQIP+3nC6c2z5U8wBgzSCaAQnOsVwSOIgwqlX1zJ4iFophjOCmVXwT3LTe
	 1WHBk4yq/Rc/z7iuzwYvgkjUo4arkUSFCiqTW4okSR2lwahfFOwMVnD5o3MAoODjfH4YG
	 /9SZIApj5ErvHUF7c+xNH4Ez9fQXPB2DizkTSLlrfCsV12c5lKRHuhDXNqOeFoIIrN6C9
	 9Ab5gsKE84RhbXXIYVRtRIYo5LdDVZaZRhC6M0fi3IdWUEqeKjK68+TfFJKZOPHmuqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tzukui.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BrIdA+vd;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AAD606A326
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 19:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3AAD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tzukui.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BrIdA+vd
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0651873abso29279945ad.2
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797449418; x=1798054218; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/9YLi6MqQ45LvDfzocWz+etLe++VfM6ketS+dTNAj9g=;
        b=BrIdA+vdj48crxVyoRsxTGy5tRFLGppNn94cG6WOy69LMQt9nZEG8a3K7bg0aevtOi
         84YXelnUIvoowkf6yeFnqDZmhvh/tRWbsV8x33Bx2rgYF8+UYw+uVithypoZJ/Blfz6u
         MY/rOvWSl6Z3nCuHLiO0dte0sFm7rPa0ZGRPH7LMx1RciMz5kKs0a0n6y9fKJYm/Uhck
         JBnGdSV3oQwbKJWb7JCt7KJnYDzmJzpnofoHbm1jgLW0EFKEv1n9jI9KjG/Kz9BK1JGk
         baHG9IM36k5dc1xLrNY8ueiJGbv8bmdQ+ddTIe8lC/Ex/mDULKdc+5u+EBOROKG97unx
         NVZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797449418; x=1798054218;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/9YLi6MqQ45LvDfzocWz+etLe++VfM6ketS+dTNAj9g=;
        b=RCGzlqQFOjrvbmyTfQdV0VkbVv6gJNWdDrDjTvboPrFwak6Jx2zPLco6HxDeL/TAvN
         RmOh6IQpoEtpvgRBhjhO3kGWazFg3WB9gCAxUppF8AarQcvKjYuOJL5xx1lcQ8ItopGQ
         c9FEgTxxCfPrrzByAFI4kB+iv2ZPdV0Qrco4v8tK4IulDjwqjjZ5V18jRwwZS7oRqeW1
         ePp2rdIYGgonGnn0bHhsuxf93Q8ZhRdah9uG0sfsuma7x5Tf7cV+E2rwabsJKT627tBH
         XBA8zjQLvokR+fuPyJs3YvpJi4oMSglPELuQqZFFikQ9/6auy95kTNiesPs3qBq9fZmI
         PROA==
X-Forwarded-Encrypted: i=1; AL+hErHp8KRKZ8wou8DV6/OY0cr+QvQ990FpMGhGdpxfv5gFpzevsTdcMixgrJNBfycTFD2pH4YBVA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHcQ4ld/Dwcblrgb+QqRyAt+YqIt6wcDOTqdjgnMyOwdkH7Uh/y
	CNK557mofxqKHlBksbjn4OVKNUyf0LEE8PeDj2S8bxzc6ed5NpLhUy9EacnVq3lJJ1cfSs5RYI6
	LxugIXA==
X-Received: from plch19.prod.google.com ([2002:a17:902:f2d3:b0:2f5:3dc9:ca6e])
 (user=tzukui job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:350d:b0:2e2:e0f8:e57c
 with SMTP id d9443c01a7336-2f51f2f85c5mr29167025ad.70.1797449418081; Wed, 16
 Dec 2026 11:30:18 -0800 (PST)
Date: Wed, 16 Dec 2026 11:29:33 -0800
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216192933.2717002-1-tzukui@google.com>
Subject: [PATCH] iommu/of: Use of_for_each_phandle() in of_iommu_configure_dev()
From: Ryan Huang <tzukui@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, 
	"=?UTF-8?q?=C5=81ukasz=20Kosi=C5=84ski?=" <maxez@google.com>, Daniel Mentz <danielmentz@google.com>, 
	Ryan Huang <tzukui@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: =C5=81ukasz Kosi=C5=84ski <maxez@google.com>

of_iommu_configure_dev() currently iterates over the "iommus" property
by calling of_parse_phandle_with_args() for each index 0..N, including
the terminating call at index N that returns -ENOENT. Because
of_parse_phandle_with_args() restarts iteration from index 0 on every
call, configuring a device with N IOMMU specifiers requires
(N+1)*(N+2)/2 calls to of_phandle_iterator_next() (for example, 2,145
calls for the 64-entry GPU node in qcom-apq8064.dtsi, or 231 calls for
the 20-entry video-codec node in msm8998.dtsi).

Replace the indexed of_parse_phandle_with_args() loop with a single-pass
of_for_each_phandle() + of_phandle_iterator_args() walk, reducing the
iteration from O(N^2) to O(N) (N+1 calls to of_phandle_iterator_next(),
e.g. 65 and 21 calls respectively).

Signed-off-by: =C5=81ukasz Kosi=C5=84ski <maxez@google.com>
Signed-off-by: Daniel Mentz <danielmentz@google.com>
Signed-off-by: Ryan Huang <tzukui@google.com>
---
 drivers/iommu/of_iommu.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index a18bb60f6f3d..bf35a2788ca6 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -60,18 +60,22 @@ static int of_iommu_configure_dev_id(struct device_node=
 *master_np,
 static int of_iommu_configure_dev(struct device_node *master_np,
 				  struct device *dev)
 {
+	struct of_phandle_iterator it;
 	struct of_phandle_args iommu_spec;
-	int err =3D -ENODEV, idx =3D 0;
+	int err =3D -ENODEV, rc;
+
+	of_for_each_phandle(&it, rc, master_np, "iommus", "#iommu-cells", -1) {
+		if (!it.phandle)
+			break;
=20
-	while (!of_parse_phandle_with_args(master_np, "iommus",
-					   "#iommu-cells",
-					   idx, &iommu_spec)) {
+		iommu_spec.args_count =3D of_phandle_iterator_args(&it, iommu_spec.args,
+								 MAX_PHANDLE_ARGS);
+		iommu_spec.np =3D it.node;
 		err =3D of_iommu_xlate(dev, &iommu_spec);
-		of_node_put(iommu_spec.np);
-		idx++;
 		if (err)
 			break;
 	}
+	of_node_put(it.node);
=20
 	return err;
 }
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

