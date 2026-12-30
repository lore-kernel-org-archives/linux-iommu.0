Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636484;
	b=CoJ+C+1KojCgzCb9TELiQtXI5Nv5H926cqvUr/B0Ug7+6SN7isYXpMTw9e2WrELITA8o
	 Goy0CqzC+eS7Bpxm0hBU/mZmbeMRbdz6yF7JsRoFtYW/lTKEFwZa6Nf+7OHilM/yaR9wx
	 wM58//YoMPTWi+Mcg2RG0S7T5BqyQHzUhlqiMCUMsSo3U8EN/QjjRB7GWQDuY9Zsreiow
	 GsY2eiaSGKhBcAf5D6nBVn5nJ7B9cL1OzKZ3gE4Psp1H4Wd7+JUCsQjcD3QxNgu4JwIBe
	 0eadPQIuo1YVwxM8HfNU3remiiKjSMs5GlcMivwQzQz/MxpfOI+Nc6pRHhKWA2yRCww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iN8Ld5ZpFrqgPJasD39QIk++z+GZUAbWLglaTBoXCOs=;
	b=zv2f4KpL6G6TmApBcomvAIeP2Lv3W2C7R731MRjvcgOewKVxcsBa6z8VfQVfSu21cCqa
	 iFxXFDL78CbA0v/XXuPNHPFaEUHZ+jxHyD7N+o1y+6yzsZN0EOsSG+x+LKoQk0cvz+5NR
	 zEU/PZ7sRvLPiXKgwc1JguVNK/TDdocW9BqadhMwDHdPrXExhaaHZs3vKYfLSvey2q8a0
	 TtTuDr/1KR7dBU20IZStgRw5daLFzEaOLcyiWbH2hIwLazjpA3F/iZdGm4NqTURYcreIi
	 Oh8/Syk1P3tsID75wTciMuSlMwKSRqBTvyjOuVy5GpY0SIw/59H8MM48bgYuwBHQ1FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OW5lyyh+;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68734606A685
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 13:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68734606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OW5lyyh+
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f76bb5e893so61473375ad.2
        for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 05:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1798636483; x=1799241283; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iN8Ld5ZpFrqgPJasD39QIk++z+GZUAbWLglaTBoXCOs=;
        b=OW5lyyh+C8lBOcYhTwQKoiaQ6WyF2sSpa0D+bYfbST3Gq84vizem4ouwq2bhIVXSHk
         GtL1DkzcrP7OnTG8DX/ervWQdzUMwIOjilWK234Y8BCcVhjMt0N0Y4bo262GGZYMWO61
         L3thVe6JcXV2cQY74uuiZQI65N2R2YcWKBvxZEr7N/M3R2IjqSHrTLhh/ZXjZNEGMF+K
         fMTM9iF4Fp3pxMovc/NZoCZDXTyFWhd3CCP4QL2BB2flhDsnClOKNvH4YloFDmbdXeKP
         JFSPyS7bl+S8XNW18OnhEtR4K1vkxL7zFtvymMmh+dlsZ30RQ2OwP5vbmrsMRyeXhnMl
         rdUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636483; x=1799241283;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iN8Ld5ZpFrqgPJasD39QIk++z+GZUAbWLglaTBoXCOs=;
        b=q3hbSbwchYHuR8p2pQMc/j/kzu5q2QaAURqgDK3s07Z9Ppuq66q7NjxKwau249ZHle
         eFYCb/YEJv0Y0JJ+33aEH57PSuYAM1UWPlUB794A5GwWWbHRdvmPRadH2Lway5bYr2KO
         fVKHgc1U/UGUsGi+dboO1LAxIlQV717KhwnSnYvdHBAec09L14RPqEvRGkMXYaliT/Ec
         z/9acQFU/CBbYC3+mjIJX99yFcQApcmY4fqVLJtXVd4SwtbBte3lzRNGAmq+ucMI8t53
         vtY+2sjSZzc4l/JGB+86dMd8Q56Upq2MDyHbZ5A7nGyqdoEWjv0gMYeNFNA0NuvCut3Y
         5iHA==
X-Forwarded-Encrypted: i=1; AL+hErGKyvNfR5KMBvAnMDki42ZUv6cqEhUvSZY7vpIS2vxhwfNcfGdJZHJ5e8JOwxei+FrJGPsWmA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEVNvIivnk5Ehgr0sJTBtSunYC1B8z74N43SXFaoPiB3nrU/uLa
	zYNDMiGSdmJaTX40H+rnCoOPM60p9hm9C+3x6ek+tLe4x7dsryAtQ2I8IThrwHV0TB0=
X-Gm-Gg: AZFdTZfX+FxrqP8+j18Dz8ZuGzfDdkovCFi3S/mhsVYsgqZ/9YpIwRQXWH4TmOsUoHT
	kioQ0cRXXRIFOMnlylKq2AbPtF1cTSpIClSidX881Rgex45Rfoz9KRe5+hiKRUbBY7WOV0dtvki
	IOIC8pZ9W/InuEtmFah1PCYkfbS4mGtqBhzdzM8nNjUdzcx8X/SBWjwuNQcUOUUC0ObGyvYQ3Wo
	BYd0KG1JuO3RWDJuuEptxLH+OLZSVCHpZlPY0uc/JT1SZOajbCXCq6EQjOIb2G0nVLztbO7CNa2
	9LbVDRwVnqusJ8HVjmLEt43rb1EQUBRrIGBwBF+r3B7zQxdcrNAsgUEijEhqAN6Ys2YQVqZv97c
	qhuIWxHI4oi1/r/xORM3WbmKhUumIO8yh/FA5AyJQoUXS8KroNR2iXgZMlf0QBPwkEesEa6/vLd
	b+bJxQvqbjVxgeixRkJthHKFuAzFt3mFaDmkDlknLnvNkdmi4/n3y026bnEwr30AmjjHuyghLnW
	bjWVKezRjDnx9ntbSoVjd/PEX62nGtPN/PiJPxO9pkduhJiKht8mOc2xbgpiZDjv2vM06TWITTH
	kH5aSYFDTRfN3O83luGHQ1PCkbCJCSiG7oOu9OXjTHXS8XHf+1Q/FUhHh9PANahXWweCXXyIawt
	J+fSDXSPNrsCUPvWlPSEhEbQiCMdyixyn6/b+leO/OzMzMjN1FairPXAqmik=
X-Received: by 2002:a17:903:46c8:b0:2f7:61a8:24ef with SMTP id d9443c01a7336-2f7722fc8b7mr227442015ad.15.1798636482580;
        Wed, 30 Dec 2026 05:14:42 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:2f77:7661:db4b:7d2b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm216154695ad.53.2026.12.30.05.14.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:14:42 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: jpb@kernel.org,
	mst@redhat.com
Cc: joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	eric.auger@redhat.com,
	virtualization@lists.linux.dev,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/virtio: copy device-provided probe properties before reading them
Date: Wed, 30 Dec 2026 22:14:31 +0900
Message-ID: <20261230131431.2564190-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

viommu_probe_endpoint() walks the PROBE response in place and reads the
property header and the RESV_MEM payload directly through pointers into
the probe buffer. The cursor advances by a device-controlled length, so
those pointers need not satisfy the alignment the property structures
declare, and reading members through them is reported by
CONFIG_UBSAN_ALIGNMENT as a misaligned access in viommu_add_resv_mem()
and in the property walk.

Copy each property into a correctly-aligned on-stack structure with
memcpy() before reading its members, so no member is accessed through an
under-aligned pointer. With CONFIG_UBSAN_ALIGNMENT=y and a probe buffer
that places a property at an odd offset, this removes the
misaligned-access reports; the parsed reserved regions are unchanged.

The driver only builds on HAVE_EFFICIENT_UNALIGNED_ACCESS architectures,
so there is no functional change there beyond the copy.

Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
 drivers/iommu/virtio-iommu.c | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
index 8f50aff69a28ef..4ace4dbaed5be5 100644
--- a/drivers/iommu/virtio-iommu.c
+++ b/drivers/iommu/virtio-iommu.c
@@ -480,30 +480,32 @@ static int viommu_replay_mappings(struct viommu_domain *vdomain)
 }
 
 static int viommu_add_resv_mem(struct viommu_endpoint *vdev,
-			       struct virtio_iommu_probe_resv_mem *mem,
+			       const void *buf,
 			       size_t len)
 {
+	struct virtio_iommu_probe_resv_mem mem;
 	size_t size;
 	u64 start64, end64;
 	phys_addr_t start, end;
 	struct iommu_resv_region *region = NULL, *next;
 	unsigned long prot = IOMMU_WRITE | IOMMU_NOEXEC | IOMMU_MMIO;
 
-	if (len < sizeof(*mem))
+	if (len < sizeof(mem))
 		return -EINVAL;
 
-	start = start64 = le64_to_cpu(mem->start);
-	end = end64 = le64_to_cpu(mem->end);
+	memcpy(&mem, buf, sizeof(mem));
+	start = start64 = le64_to_cpu(mem.start);
+	end = end64 = le64_to_cpu(mem.end);
 	size = end64 - start64 + 1;
 
 	/* Catch any overflow, including the unlikely end64 - start64 + 1 = 0 */
 	if (start != start64 || end != end64 || size < end64 - start64)
 		return -EOVERFLOW;
 
-	switch (mem->subtype) {
+	switch (mem.subtype) {
 	default:
 		dev_warn(vdev->dev, "unknown resv mem subtype 0x%x\n",
-			 mem->subtype);
+			 mem.subtype);
 		fallthrough;
 	case VIRTIO_IOMMU_RESV_MEM_T_RESERVED:
 		region = iommu_alloc_resv_region(start, size, 0,
@@ -536,7 +538,8 @@ static int viommu_probe_endpoint(struct viommu_dev *viommu, struct device *dev)
 	size_t cur = 0;
 	size_t probe_len;
 	struct virtio_iommu_req_probe *probe;
-	struct virtio_iommu_probe_property *prop;
+	struct virtio_iommu_probe_property hdr;
+	const void *prop;
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
 	struct viommu_endpoint *vdev = dev_iommu_priv_get(dev);
 
@@ -560,18 +563,19 @@ static int viommu_probe_endpoint(struct viommu_dev *viommu, struct device *dev)
 	if (ret)
 		goto out_free;
 
-	prop = (void *)probe->properties;
-	type = le16_to_cpu(prop->type) & VIRTIO_IOMMU_PROBE_T_MASK;
+	prop = probe->properties;
+	memcpy(&hdr, prop, sizeof(hdr));
+	type = le16_to_cpu(hdr.type) & VIRTIO_IOMMU_PROBE_T_MASK;
 
 	while (type != VIRTIO_IOMMU_PROBE_T_NONE &&
-	       cur + sizeof(*prop) <= viommu->probe_size) {
-		len = le16_to_cpu(prop->length) + sizeof(*prop);
+	       cur + sizeof(hdr) <= viommu->probe_size) {
+		len = le16_to_cpu(hdr.length) + sizeof(hdr);
 		if (len > viommu->probe_size - cur)
 			break;
 
 		switch (type) {
 		case VIRTIO_IOMMU_PROBE_T_RESV_MEM:
-			ret = viommu_add_resv_mem(vdev, (void *)prop, len);
+			ret = viommu_add_resv_mem(vdev, prop, len);
 			break;
 		default:
 			dev_err(dev, "unknown viommu prop 0x%x\n", type);
@@ -584,8 +588,9 @@ static int viommu_probe_endpoint(struct viommu_dev *viommu, struct device *dev)
 		if (cur >= viommu->probe_size)
 			break;
 
-		prop = (void *)probe->properties + cur;
-		type = le16_to_cpu(prop->type) & VIRTIO_IOMMU_PROBE_T_MASK;
+		prop = probe->properties + cur;
+		memcpy(&hdr, prop, sizeof(hdr));
+		type = le16_to_cpu(hdr.type) & VIRTIO_IOMMU_PROBE_T_MASK;
 	}
 
 out_free:

base-commit: f3d33255bcf9160bf76d7e319efed01da63133de
-- 
2.43.0

