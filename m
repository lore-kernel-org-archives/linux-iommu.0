Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375531;
	b=lnJO77oLqPFsvAZagbAthsnKxICcQbYAPWz8JrsEz+++DRvGDwBYJKYSGMtZw9zWGJ/9
	 dALpz0FNS+nPoTK2Y5rOrYuMsYGeAMS4k1wFZxt793uH7EutY45XCBmNmulbMtM53Dx23
	 sDwZptqXe2SdPc1niftoARj64fy1De1wOnGfPaRAqPW0z6EPvV3w2tyhTba1MoZBFo4mX
	 6x6Yn67J5olyq6rAzzqmp1ytaxcmIYKIZSOz8Jg/iGDcdb6R4EsXTM1UPZXBZ10hJ8f5v
	 G+ikvor97skJtIKnJUGh9W+iHzXTPGxzFHUIgd9f+fsrf6OhmPtp52vnSjsAfuhhHBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375531;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=paRBfxM7Ls1BN3vx/G/+r7VjYl7s8nAH84beT/w2qwo=;
	b=mgK6tFDvk6sH6zY62FSP/gfXh0xN7IaEsWFd3djnsZYOtFuYqvPs1iu73vPFRTjRRFSf
	 pDcHBNsrg/6bOn6EvKc2ZDdLOgA+/MYWDQWTFmeuN7bl3aMansIRkjdnb7qDh65pzXa4n
	 fV7N33laGAe3Iiwf/UA6JL+LkyeLw00MTP8ccBjXcFj1kprX1Lkk9hoIYZzO08gD3w+DX
	 /ny5Fl8lAfSPWmUESY8jFFoeukKU++F/ySKzmy8T0FO6L0tJKh3xRCxnVNeXRPp5lSNkA
	 MrRWw8zFfXCehHxM3dqsvtmr/pzzrHvNCeLNVMbV7Vwk1J9axpONRxuXuREXbBCywwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q1cd0w0D;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E62606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 09:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E62606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q1cd0w0D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=pa
	RBfxM7Ls1BN3vx/G/+r7VjYl7s8nAH84beT/w2qwo=; b=Q1cd0w0DbNRmvcyIdc
	/1eWuczSdq29uXcwYb5Wf1g/3q7KRvpACbbJJ9vVxZlYeHUbiK3PcAsXEWwD0wCj
	74p7l3dOP6HRyPfGdbXRwQgxw55y5sP9lPZpeo0IiWH+URwE2LZpNfHv5/yUBuk9
	1KVL0xNeFE/fAAMM5H4/2sHLo=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3P5bHgxJri1kRMg--.27847S2;
	Fri, 04 Dec 2026 17:11:35 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Yong Wu <yong.wu@mediatek.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: stable@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] iommu/mediatek: release frst_avail_smicomm_node on error path
Date: Fri,  4 Dec 2026 17:11:33 +0800
Message-ID: <20261204091133.1768448-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3P5bHgxJri1kRMg--.27847S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArW7KF1DAw47WF1rtF48Crg_yoW8ArW3pr
	43GFZ0kryUJF4fWa4Iyryj9a4jyrnrAFW7Wa1Fkas7Zrsxt34FywsFgFyFkFnIyFWvyw13
	tw1Ygr97CF1Yyw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jJ5rxUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7ghywmsSg8jbpQAA3a

In mtk_iommu_mm_dts_parse(), frst_avail_smicomm_node holds an OF node
reference acquired via of_parse_phandle() on the first valid larb
iteration. If any subsequent iteration fails and jumps to err_larbdev_put,
the error path releases data->larb_imu[] devices but never calls
of_node_put(frst_avail_smicomm_node), leaking the OF node reference.

Clear frst_avail_smicomm_node after its normal-path of_node_put() and
call of_node_put(frst_avail_smicomm_node) on the err_larbdev_put path.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 6cde583d5352 ("iommu/mediatek: Improve safety for mediatek,smi property in larb nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/iommu/mtk_iommu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/mtk_iommu.c b/drivers/iommu/mtk_iommu.c
index e3d471701..0e039593e 100644
--- a/drivers/iommu/mtk_iommu.c
+++ b/drivers/iommu/mtk_iommu.c
@@ -1265,6 +1265,7 @@ static int mtk_iommu_mm_dts_parse(struct device *dev, struct component_match **m
 
 	pcommdev = of_find_device_by_node(frst_avail_smicomm_node);
 	of_node_put(frst_avail_smicomm_node);
+	frst_avail_smicomm_node = NULL;
 	if (!pcommdev) {
 		ret = -ENODEV;
 		goto err_larbdev_put;
@@ -1282,6 +1283,7 @@ static int mtk_iommu_mm_dts_parse(struct device *dev, struct component_match **m
 	return 0;
 
 err_larbdev_put:
+	of_node_put(frst_avail_smicomm_node);
 	/* id mapping may not be linear, loop the whole array */
 	for (i = 0; i < MTK_LARB_NR_MAX; i++)
 		put_device(data->larb_imu[i].dev);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

