Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039300;
	b=w08+W9e8AfoMuGt2iyZ2NcBL4jKR1/shydxvT6JQqn+PJ3Ez1fCMsxm6wYQ1aCZbUvdN
	 +R/QR7KT1i/iXQdP9Jez9GdyVFJSeApHYd5QiMQDOrUjMXHpPtH8yTYLnPo1PiFj2N27S
	 WDEIRb5EM9mpJKy19VHzN1+sdPBFXW1xnXjYMkibTATfC4DqWDbG4vmcpZnMGJsXJSqFA
	 tPXRNWBzmRBBVLz9gMvYv1fnB6sTWKRRPnAVweZ5UcOXqyjTRt5fDsrW59i7kRtFiV/4v
	 dkGinhoFKezPNwuXEQT1yP2VnQFSvVPuF5I+UA4deV74nXyS+eJLY7V+sPW4kd400WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039300;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aHpnCDtHD1t3huSENL/jkyQMAHHGD+Yh0IoqsYMmnFA=;
	b=bJ/mrWQDVQUYed8ECgshrgH4qTs09GwbOPMGISNPLavX56Sg6VJIWDCzckaNfFarEYWd
	 Zp25ofGaGcgyDuE4VlUZ37Cu67fO7l5oUJkweDRROwW1f7eiC4cRR7TcLhjzmDpA5sG95
	 91AqPLs3DzIMCg9rVFgrYd+sxMNjHUExLCSiJhbZ+XYfc5iSLz6myXjsgw70Gn0wJYO6H
	 H6viCp1vEz53Lg21/b0GPlyMtHEdAqSTvJyC0kZxCVuu/yw5fJUReHkwNX+5vjKof/PLx
	 gMQ5q1JFtSmo2keRaIsUp0fb7DT58yw+DTOJkOiyldmwsxjv4MSR963AwK1vzaI1OPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MJZQgyYu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dTciV/bx";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90E6606A32A
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 11:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A90E6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MJZQgyYu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dTciV/bx
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUB4hc53431628
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 11:48:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=aHpnCDtHD1t3huSENL/jkyQMAHHGD+Yh0Io
	qsYMmnFA=; b=MJZQgyYut7KD//6PoVKzypWuRjuOBDksgx3I/yF1Tc8U1uuaNbd
	3FcURvmltM5XQ9RVZZDBomc72aJmgueX5lpbtiteJLnikOL2D5usdk9LmHlLCr2F
	dTGo9CfdqxA/X0oZivxKaxkgcsCaKdi5R9ubsvXZeJQKzSmPVG+ZktuUKKEBgPEe
	VZ7mW5P/ZDFyqctKS2henf7C8HvM2KB+4y7aXPuAipYVNZbBiMj02wHdL9b8fNho
	jRQ6BMIg9Ei8HWHI3lYK560+WZhZEU/biHr+QHqNOs6Ydj48UqS8RnwtE5XTCNAL
	VfCnS8OwRAdBSOPgX0y4Kes9Xe5KsiGV4Yw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyg5g5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 11:48:18 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so4046154eec.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 03:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796039298; x=1796644098; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHpnCDtHD1t3huSENL/jkyQMAHHGD+Yh0IoqsYMmnFA=;
        b=dTciV/bx48s+ZgIGxHLRWwQqDfOSeNMVkNcbAXMb9vliXeUAolI+8gnGN+/jd34vvm
         SDB0rx4LuLtCMvq+KfkNyUhtbi34SpVHTwPOHDXBMNAPdewJ26S5YiOZJULmG4khAC/O
         tpO+iG/HWxWJSyev9+4uCUhGGzK5pxoFmDph1Ef4EioALF1XASOMtp4VvsZsQ82q2n7P
         LHy6cFb699vcl8Hxb8/FCeE62cz0BdeW8LftfQ5X8Xy0CXl2MYZhi5HdYPfQ1ka0g++9
         100ujpQJrRLPQpdeJOPJg6R/SrRU6zaCNvWTuxVwQcJRG5IE6ZzC0oMxdPQiIrHQnrgq
         zh3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039298; x=1796644098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHpnCDtHD1t3huSENL/jkyQMAHHGD+Yh0IoqsYMmnFA=;
        b=gsNpWOQdJ6Ero/Rzhtqolf3aMZ+8toWeFXWCpnv3OSUrlR1K4sa+GQ2o64lQkplEFc
         CdAGVzfDIuuQ5DcEonZNB6Nf0mJQDKksT8QnnfcER9K5j9bMPlv13nQe5FSTUU6v1Azr
         b68NV1s+tkhOY3tg47aLTSgzfr5Ht4pAArXB7U+XRa3xPew3kUIkbUCqoWJWd/JRpSAN
         cd4Pt5g3IYi4M2nRJxA6Nq8WcWkzN7nXL2VxPvEivhGOYdIqj/ghawxS1fYUxFccEdNy
         /M2eKy9X1jsIcw/PSSMeStok3natl9nMJCR6m3ovMJdk+bmmJ0GRj9RnIkbc0fkUOAYY
         MJxA==
X-Forwarded-Encrypted: i=1; AL+hErFW84sTZMu3ltax+mCXJeolrY05qivUV1ZfcopQhefIVHp5bu4UbAFaS1+5B5XlwJqQZeChBw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8PeHVoX/d7yU0157LFz4CF+WMHgdOInOD/yWRWYudhWgFB0Ehs
	tET6kV3mgxQlPH3Vx5ecRRZHSw9rJJEAeO22hC8c4pOiOPKCzs3FO/lfPhZD5Qg9JxDqth6mY+E
	UATMzD8tWYl1+GUo6iZIA6vF/bwnu6a910h8NneEtv3aAIOYQkiJbWLhWRg==
X-Gm-Gg: AZFdTZdDLuOBySYmKAJ3jOlZTw0NX+h/VjfppWXwyqvFmgEsHXHRt5Pvpmxmv5fwGuu
	38klb0RiTj04dES22swZJZaBeOilNPgpWGIZDkX7+DPMt6je7hCVtJTGoRWwau9//aZPkZTJWoQ
	/HYTeRT5Hjm/PBxag93+qaHa7ohiBBezx+Oip0ZxTlEk5x9Ke2+BYCSuxze3OzT2gV1rAwRDdeI
	y5gSUs36RrNXLTuikvdfoBjog4acs8oHnFCkbkLvoDa6J48SWNRyJZmSinWKc4N870LLILn/uB0
	lZ4X3UfNOcSEEM8LhottMXOreu9R4+z/IMg1plM3GxetZjTXDDUTTY3H8cG/1BQiZPbPhke6j/P
	L7vb1O9mTvUT+L1stoTz0gCc5jfSgmRhP2Pcw9YdDjFW2ls/ix9w+5OyDpcDIPzT/glKqXwU2lM
	QHjCRAJ9tCpchyoceMINm57RWTLQ0iQeMdFgMm
X-Received: by 2002:a05:7300:f68e:b0:383:d3d1:f31e with SMTP id 5a478bee46e88-3856e94760dmr31648202eec.6.1796039297820;
        Mon, 30 Nov 2026 03:48:17 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:383:d3d1:f31e with SMTP id 5a478bee46e88-3856e94760dmr31648182eec.6.1796039297333;
        Mon, 30 Nov 2026 03:48:17 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm169244660eec.3.2026.11.30.03.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:48:17 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, will@kernel.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: robin.murphy@arm.com, joro@8bytes.org, jroedel@suse.de,
        sibi.sankar@oss.qualcomm.com, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH 2/5] iommu/qcom: Invalidate the same range on every context bank
Date: Mon, 30 Nov 2026 03:48:10 -0800
Message-Id: <20261130114810.770296-1-gopikrishna.garmidi@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX4QaB6xupxoEN
 8p0rhFyiXKlZM2xCyycnfmQsrav9mvE9qi8Hc3HnTvYjgdXAPUvMWsmFk28o/CxfFPytifJnQO7
 8X40UXMph2Dp3ePQATEQHg9pYQ/KvEGEkiEk2pqTt0Y4bHMWAwmTyW3xu3HFFjf8cJGprGRQt6/
 Tk5Dtr7nIC0bi5kbzVTLW7SyTjp/m5eb035WYSEMYRHxbTN4dyhjrW2ITXRyZhf4QdebsEL9JiT
 zfkhT1Z6qqenf4sIcg6a8rt/7tDDFt2NjnVrAEyajdgndtMOc2cOskKxJ2lDmTz7Qwr/Y/OLLmO
 ZUT7LeT5HUnzT0knqKlfafALSagiGAvWOemAv9wTOS+j+X+AVpKjiiYa7hmXerdxVvR2rOVz2+S
 XcZ5WhgEYT8hRZA+y2A64oDp7ES/elmF8+bpZ5UAdcFVY30U/r7nNJUxHWXsaOXryRze6ZD42T0
 4n7TuF09l7Obf6j/OSw==
X-Proofpoint-ORIG-GUID: iYK_LYrirYWHOlrOS9Bkk1Wqapu4lYEj
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d6282 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=WsxGCc7Tg8e2odjc1tkA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX+rllOHtEVN+4
 Db5ISdyam/CAF1/NjWBzAahQFT6UXVRzhezL69tBfapPalvD/9gUl7LZdJpZImlHgzmsd2XHsZe
 R5ybGLDxTZnwOsZAgcqVNNXNuAdm+qs=
X-Proofpoint-GUID: iYK_LYrirYWHOlrOS9Bkk1Wqapu4lYEj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1011 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300046

qcom_iommu_tlb_inv_range_nosync() loops over the contexts of the
domain's fwspec, but updates its iova argument inside the loop: it ORs
the first context's ASID into it and advances it by the invalidated
size. The next context then starts from the end of the range with the
previous ASID masked off and re-ORed, so it invalidates
[iova + size, iova + 2 * size) instead of [iova, iova + size).

A master with more than one context bank therefore keeps stale TLB
entries for the unmapped range on every context but the first, which
allows DMA to reach memory that has already been unmapped.

Use a local address for each context.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Found by reading the code with the help of an LLM.

 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 96903cd9cfc2..c52e7a9f8233 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -156,12 +156,13 @@ static void qcom_iommu_tlb_inv_range_nosync(unsigned long iova, size_t size,
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 		size_t s = size;
+		unsigned long addr;
 
-		iova = (iova >> 12) << 12;
-		iova |= ctx->asid;
+		addr = (iova >> 12) << 12;
+		addr |= ctx->asid;
 		do {
-			iommu_writel(ctx, reg, iova);
-			iova += granule;
+			iommu_writel(ctx, reg, addr);
+			addr += granule;
 		} while (s -= granule);
 	}
 }
-- 
2.34.1

