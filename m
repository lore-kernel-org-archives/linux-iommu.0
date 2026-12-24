Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094469;
	b=loQkdFiAnhoNXV+Jj4Y3OVyPkze9i37Appdzm7rPatW3tui44mP/n9MAuw99/62aXlgj
	 K/BEvEiOuMSVhZOJdzbmZoBZcO+kxMUlCFxj1KXjqJ+0wmSKtZCyOXT/0CUaoqMrCzKBL
	 bsV97uxoFywyi16dtrn7ynidIeUhZ4sMbXBFfRVz7op9CfdwqzsU7cYVr0YwWravYOK7v
	 6JToU/FfyNmzg6F3e8s/hYG9Aq0muEJ/hErKwO9cTT7Ve0WWgEA9kZp1EMWGRSRqZPkBT
	 9M9pCsBVaPc+BFcJfURFHnsnEdAAe66PBLeizjSvuiqD6KxMw3lONpcDC7c/42g7vcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094469;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WdnNcIVFiAhnXtMIW1I5R0vKFpTioK7CfGw+tfnXiUQ=;
	b=DSPYTu0uPtwm8GC50JxYMiv9JfphGOWguh0NyOd0XYdyXb49t7FVR+3Eu3LqouHkNzPd
	 j9wqFWpyD1gAxuPwjdxEqXRaQxfOzYl3ZKbSew9yo4/btzZjNP+6jaJDtPNA1vk+vwCHs
	 tykS1UaxN8gSva25KUNFRkxcGyLWcUZu7p6tbTvY+UqmWp9VshdRImJ2MxhAMCT/XnP6z
	 fQGNnzzwhIdDFdXhLrdkN1PvQvGEBbN/HqtGcZ4P8RPjjFL63NLPZeNIJWmlYvY+Llf0C
	 wzSU/l846ujTmbGjewUSQVA33ZKSPXJ4aNNPSfD2iBv6QhUnKEu92tCrcgIdMfU7I+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItiR79Wf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQtWZYO2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0DC606A31F
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A0DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItiR79Wf;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQtWZYO2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5ST5o1470584
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:41:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=WdnNcIVFiAhnXtMIW1I5R0vKFpTioK7CfGw
	+tfnXiUQ=; b=ItiR79Wfs6f4xVejPYsvTrxXErOWNPCoz3oWuCaORzUHYnQflH9
	pGBBG6kWeRiHpVxZ/H8G3yDfGADVQPFnrLWbfJy0uKLgzklfLC8RH+3s7YU5SbUt
	oyaxmDdkNNGsj4+MReatin2DfUWvhh2Uzm1dqgHywX4lO1d2GTeakjHU1st1O6i3
	w/21VRuwZf2n04MMQ979UkEMyljMQnh1yQdDbBs+kz8QQmBL5U5zAShur18gVtjc
	K4ScjX9Ccpy9B1mH+ioM8bI17lUx8sArxCCQi33vtHU99L12g262RLJlM4khC3Xo
	wVfUIgSNMbIoiKHn5ppqOf81ZZ4S498gknw==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd8ypp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:41:08 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8649a867ecdso2723786a34.2
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 22:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798094467; x=1798699267; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WdnNcIVFiAhnXtMIW1I5R0vKFpTioK7CfGw+tfnXiUQ=;
        b=GQtWZYO2Uo6k9fnSVyXrNviU9zVYGduQdR/1uoH7nGjFaissNUkvJaeMjTAzaCHWvc
         P/wQ56aeknKZW1s87Et8Sn6vU7ul/7yWm4qVNPfzPku+pTJCHOuIAXl3bDcD3M06RU83
         fA0xaBMAUSk483Q5eHyAdkWqGg5gQXYjgkYX+8utYoauf3LsSMdnB5CMDKnl09dqJVEZ
         qibKFmYeEeRr2HU0ozUo6AFUcOhUNGiqm04LT80PFDJsWROeOlDsI0Uzk5BwtmkaqpcS
         6RvDYWFObkgr0HN8yjD6mhXjAGkpS1ktgQi69nubhhcI0EHXdh04uBS2BXoILmdhlAkC
         NSgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094467; x=1798699267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdnNcIVFiAhnXtMIW1I5R0vKFpTioK7CfGw+tfnXiUQ=;
        b=qDBRt1yvY4QAlXYwb7WMvR4GQ7hpAfyAmY71xIj6ngmEjoYgUTw15OSBVYRzVlfdN8
         QkGNPQedBPAD3PGQJ5nWNVVij8oGlZ7/w4oZ/otecUWruJLx0/mqujBO8nwNAO8ld0UG
         r/whBhw/+BzIHdCJMAwwH5dHScMO6ibvRsBVkZTM21pkzv8oU3EqVuD55lQXaaQI05Oc
         5PQAFCU7FBRlzTtTsXGsx/G/2QSPkBs+LkEXuw2q82iaNO2V3bjOJFvqYgYq/pioM9x1
         kYTjKMQjBnVGyomlQzpApndjr7fAOvTuCYdfkXm8FnXJZXzIl0BywInlVjUuIrSmjhzS
         rGBg==
X-Forwarded-Encrypted: i=1; AL+hErFfOfbKFabe98zzwwDn83yAk+0aMYnObX5UJ3s6jwgfBmmlU7MVLSoPWlgHQKtf9R47p46wtw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFKi5ZuOmC4/fL2MvCs7uqMkSJpuTFuQXtR95xNBLfZl+PbeKGh
	Km4BXT7FUnc+JotkBPYaHmQu2UhrQMGY7/nk+G+2phU1bQNm3nzi4gVL8V2zdG67qJPt1l+V9Uj
	Wj9Np+mcj2ApE8AyZWhMhu6mgpLfmtLj7a4PcDfBTWZNKKSSzUJ8qAW5ShQ==
X-Gm-Gg: AZFdTZefBJk4DrdXev/2cOT09ysnhw6oYSssu9GHGpAv6ZRZ9GWSaVvCO+epGejYcTq
	r3hEQgxsOeD5waXs1FKMHMVoV513RnrUx+OcTcm0xRIhkevG2uz8VqWjkQ8uGPH8wrvV4BJ0Ldd
	/jgoeOr46Lkh8xKJcuSeDKBO0MaZm2fc9TLJftd20qxTvza9H3QS9gFhjxQ8bmKxS2fBMMvEXjl
	Zw7iXJrNRNoDSctOtm4U7NzGwCW0t5aRJKMZ2OcNkfQrbbJvXrDC9K+16+jFVzHNlo5yYJ4Kl7g
	XPkSZt5+XVAcTVmyP69YuxqiWUSH5fYSunRGyuCOwKjnQwfazTvYQmCRfA7C5bQYV+GY8yZCuXx
	gVWVdh1DtKppG7AI6gBrEDrVpZVjTq79pWGV/HH6X+I7gEPk1vVu/ff708XJKMNE21maWhAWrcw
	XyHJxnWj7mGGFQhk2lLXNisBx5wRdf7o6yp7mp264FbQPBOE0=
X-Received: by 2002:a4a:d1e6:0:b0:737:7fc0:776a with SMTP id 006d021491bc7-73ac78ca6aemr4739147eaf.78.1798094467487;
        Wed, 23 Dec 2026 22:41:07 -0800 (PST)
X-Received: by 2002:a4a:d1e6:0:b0:737:7fc0:776a with SMTP id 006d021491bc7-73ac78ca6aemr4739132eaf.78.1798094467008;
        Wed, 23 Dec 2026 22:41:07 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665512736dsm14530995a34.22.2026.12.23.22.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:41:06 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robin.murphy@arm.com, joro@8bytes.org, will@kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>
Cc: logang@deltatee.com, krzysztof.karas@intel.com,
        sebastian.brzezinka@intel.com, joerg.roedel@amd.com,
        iommu@lists.linux.dev,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        stable@vger.kernel.org
Subject: [PATCH] iommu/dma: Only restore the scatterlist entries that were prepared
Date: Wed, 23 Dec 2026 22:41:03 -0800
Message-Id: <20261224064103.3521954-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-ORIG-GUID: ZklsWjFaMq2mtyp1aGKMEKkjO4mydmwG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfXwnNMiFQje5mw
 OiWJg7P8o/sRrV5afvzeLFepX5CHWBum3RigFq0ZxnROj97cyG+XpLUA+EMB/RfAKOxP/jRVNkc
 nnFNuMHlxT336Tbvn5YF/h3n9PZCIwqGQNEfswG8XKww+DEniZ/f5CO8U/b0pXKg/jbLanopUhF
 h6NvKuu081I20h5jgkh7bBvBWmqD67UTG4WFS6b8Fd5gIIxnQSsSSx+u+FLwEbYSfJPHE0lbBRz
 9hAoTHxBfilwGfOA6+RK2sQysO36J6usFos32uhaM8tPjfukCEFYeQcESOgmtkgl+BXxldV+ZAJ
 yxNXtNxo0icFlOfI4nVKOTuTwksQEa0I3DYxVLAgpqvq1SS9LtCg1/TtCk0lSCOQiAorVY2m9N1
 yrVMiH98u7JE6vASW/NNmYgNGPebGfAw3COr3CCMKKmDcbwne3qbhsuaMBcHpCuoYrXOOEFERBA
 8poOk/yx3lDAmIpW01w==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cbe84 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZBN0mS99MAN4pFM-lhQA:9 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfX6ihb1lFVYUPa
 8d2tgjig/BSVllVC/EUmmIXQUOnUrqK6XL+wUMG7O3i5kkMN/b/7EJg6UOoqYaXHaEG0plMzPgs
 XVhz90LpFh7fHgr4IA9mWTEhL/SuX/M=
X-Proofpoint-GUID: ZklsWjFaMq2mtyp1aGKMEKkjO4mydmwG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240026

iommu_dma_map_sg() stashes the IOVA offset and length of each entry in
its DMA fields and adjusts offset and length in a first pass. When that
pass fails part way (P2PDMA not supported, or a length overflow),
__invalidate_sg() is still run over all nents entries, and it adds
sg_dma_address() back to s->offset and replaces s->length with
sg_dma_len() for every one of them.

Entries the pass never reached still hold whatever the caller left in
their DMA fields. For a list that was mapped and unmapped before, that
is the old IOVA and length, so the caller gets back a list with
corrupted offsets and lengths.

Restore only the entries that were modified.

Fixes: 30280eee2db1 ("iommu/dma: support PCI P2PDMA pages in dma-iommu map_sg")
Fixes: 1c8f6308e557 ("iommu/dma: Catch scatterlist length overflows")
Cc: stable@vger.kernel.org
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Found by reading the code with the help of an LLM.

 drivers/iommu/dma-iommu.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 4af537120236..509cafff22ec 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -1433,7 +1433,7 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
 	size_t iova_len = 0;
 	unsigned long mask = dma_get_seg_boundary(dev);
 	ssize_t ret;
-	int i;
+	int i, prepared = nents;
 
 	if (static_branch_unlikely(&iommu_deferred_attach_enabled)) {
 		ret = iommu_deferred_attach(dev, domain);
@@ -1481,6 +1481,7 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
 			continue;
 		default:
 			ret = -EREMOTEIO;
+			prepared = i;
 			goto out_restore_sg;
 		}
 
@@ -1490,7 +1491,7 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
 		s_length = iova_align(iovad, s_length + s_iova_off);
 		if (overflows_type(s_length, s->length)) {
 			ret = -EOVERFLOW;
-
+			prepared = i + 1;
 			goto out_restore_sg;
 		}
 		s->length = s_length;
@@ -1518,7 +1519,7 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
 			 */
 			if (check_add_overflow(prev->length, pad_len, &new_prev_len)) {
 				ret = -EOVERFLOW;
-
+				prepared = i + 1;
 				goto out_restore_sg;
 			}
 
@@ -1552,7 +1553,7 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
 out_free_iova:
 	iommu_dma_free_iova(domain, iova, iova_len, NULL);
 out_restore_sg:
-	__invalidate_sg(sg, nents);
+	__invalidate_sg(sg, prepared);
 out:
 	if (ret != -ENOMEM && ret != -EREMOTEIO)
 		return -EINVAL;
-- 
2.34.1

