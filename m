Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360314;
	b=b4bmIH2qNvddBlUvH43oekTBE0CPUMoITGHAKhGZKB/XX5zzgDvt0/OF26uxs8skh6HF
	 vttvtq+rp/8buIpjS713PO8dOviBXis04M7L/QX8wG1aNHRiucnC4EMP4bndtz5Nrez9t
	 hKKelfrvO2+iEamIaIHDBzfu3pmfgidSuBSWnDBy1tibFSpRXpErAUx8BuU9dkcx42LBP
	 5tyLHObgwI4qXkf/Mgagotr5wppTnBeAhNxb1LBxltRBQYYjhE6Vl2t3ALB+nJ+RrplhT
	 9EzLPUY5Q3hppL7mdfxBKOG1Vk28Bu50/YuH26KOKgiPPZDPeuPqOzoSTdgUWBQcAHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
	b=xQSVD4nPNTUGwZE0eeTYt0ymiTfSgxcjLP3r7lmezN4VaZuDWg3z5ag49EXG1Rb7i7q5
	 zBT3TVwjXsye+2mHdVspoKrzGyqBLh8WR9LGbjZRObu4Shq73Q2lYGRWvhGncOBf8h8qF
	 bEHMVwDn2SsZkmMLGCc2bH734f0LcCzBD3xsBfuG2bNqlKPEzC57fO0cAy22rEC71GjVs
	 rQdSHh/NPZhiACOA/3eCkOJlt6oYLrc23efbrSbMhjL+y6wIydORoVWccWsHwcTR+GVKq
	 oQlm+zHLgwecy1KFYu35CsOZNa9gNjpYxRwhy+EcyASs+1VWGltDzcxXnwDmjWzhkDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="U6g/On/E";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hJvjwaD0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1368B606A320
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1368B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U6g/On/E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hJvjwaD0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vCph721950
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=; b=U6g/On/Erd96GsPp
	EDA7gZfZafNIRafLIOwUKXUSKfNDR2hwXYqSJ1+1+2AXMpqMLQnMHYDBS9JM1vlo
	+4l59woRoj25SR6cNiDYyqxQvIjgnFdOm6+dI6hG1OeIV7JprwtVwdgfkSxYGBHt
	b5Pcgn2tW6Jp4tSCokmAc4wuRawRoleqSP/2WZoC6tDfEVFAu7OS3QSwC7TEEsOW
	FpjuqJp6aXfoLERpscDhC/sVFV3c+38ZJ17ZwIyRQ3fbHHC8oP+eHEnD70JZAjxe
	vp4jUgRAYPJ9GuyzRdzUxoNiKuRsY9YrbRuqcLSAJ93CKNMSzWYwoO/FKIUAneK2
	b6/L4A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh27vm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95452706a02so510066385a.2
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 00:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360311; x=1798965111; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
        b=hJvjwaD07sY++QnnCOEFD/4InGeRP+pXZ5S/PeBzeFhNzoLGUzzqRX7R2Si2IoRixw
         SJ7rcSNfRfXGaYwBtqelqDzSEpzR8G8kSFuB2V5AxOKNHKdj1DmO0Z9F3j1M5nf0es4t
         bkHaa/B/WPlZuPMcZkOC/tajAS0aXKWzHpJanno8ywBSmxA3WkyzGgW2YcgLz0kir9vP
         wxnzj0QC5RaB0yAJGahQyFbc159lsVWML3Np+aizIevdlVEcLzqMdnlRRDBCsODwvAvr
         uO+jvZr9/GEUj7CadkCHyITDO39e7Cnw+jo+I9J6R5UU1RRb1km5fCeEF18iaYYGtPVA
         lt7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360311; x=1798965111;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
        b=toFipFzMxgIN363Xa6NgEIspcplGYwv3IHjh3HNLKD64qv5GoMjBZCD+Dr1cMfywbO
         qUs/BTktJY9XjyfuI5VADwDdXj/ZpN0Lcsz9Y9xPu9cmKDe3Swo+ppPFHqMAGQgK2Yqd
         9FdEbN/2pEfpC4ohpfuxhCXZ6Jpc9NFZJrVgUYRkHSfLJTDPCnctANMgOqBv2QZjw5Ye
         +3kNBL8nk14O8TCm8INUfiEzKg/InNDQ1/GcGkOwQou++ZMt+BxLFT6XoXPomENi4WFb
         vsIL4X/4E446hWN/7DSk1qnqkDgLHbnVMrJQEvlcWaVytv/F2WEjH8zhyecJrAemVW5V
         ii8Q==
X-Forwarded-Encrypted: i=1; AL+hErEFOQnKdx4bE7zep5B0d//hyZtxevoY2TcZ50db3scgbjPvuCE3qD2klHDnwcIWtyLPh4QPzQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uErTJBjY59DIcEablm1IRgA+Tbs3pLTcDsupLCwI4hjvlst7tTv
	tu2a16Zjto7QWY05Ivj4pr5XLo+w4NIlXX96p6ZrcuukGmFfIgb4FVqhyNmVumDOtcpiS5il5Mo
	8iztQamDq/5v1dZMyizO6lfycok22pan51dOI4ixv2qDMasVAVK322nWedQ==
X-Gm-Gg: AZFdTZfTXAfzx/Xhru50jBWVe6XfFpPmW7XKThhorC5hWPUWy95xgMvtYXk5sDvyvfH
	1VTIgRiqkflE3B94593u3hY77F6TntXfeNrA/N8VxnRWdA/XKBKRa79roz+RuedO3IRuV/OUqsY
	8R5u/Aji6pUrZpGJ39RgxTqa+/p61GvjrbBZ15+WS/M5QTvMuGJOSNUZU7JuUDYTEo/eInGT7uS
	NXyiK4tByBKSugPuO1fySvIwxyXgw1JFLWHONnZhXRcfoes3m1s+LdjbuZFpn1X74f441RKm0zm
	2eRpkNuCBZYCUEC0y8ja+gBusvg60BjBg7VcUbpslzvzQwBI+BLlAIcanFMygtJEEmSW1bnqr7l
	HQ/Y4NcN35JR+POpwtF+uoJhRXsjLc/SCNXEjYgnvBIuIW0Dy7nMm2IlqAypHvEQvlCDHBQzdBq
	SqXtnEO4VNyTdEDzYX62m3T/eey699DN3RxzGAXS4nL/1q0f26jKrfE2fX9pegjtsTc+3TF3Wq
X-Received: by 2002:a05:620a:8e09:b0:94c:b159:dd2c with SMTP id af79cd13be357-9562d655c8fmr2331801685a.81.1798360310908;
        Sun, 27 Dec 2026 00:31:50 -0800 (PST)
X-Received: by 2002:a05:620a:8e09:b0:94c:b159:dd2c with SMTP id af79cd13be357-9562d655c8fmr2331798985a.81.1798360310484;
        Sun, 27 Dec 2026 00:31:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:21 +0200
Subject: [PATCH v3 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sdm845-slpi-v3-3-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2379;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=f2+IhgIotBmtUgu1wwhX2iNWpBt5rFrRTRhtT5mNPeE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzfEJnMX0kf/+PPUshwMMOMWCfnYJ+UasI7i
 4emz6t+EUuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3wAKCRCLPIo+Aiko
 1bfVB/4nBeYQ5C24JPEIsOU4j9bB3/SXtYgNvnpZMEoD2+o94CiV6SORCJoZwiICiMeumfRm5UY
 9N11fbRpuH1A/G1JCI110q7z50tOzmXNu14AwSXNHgGi/kuYNipW/OpuVYK9jOoDagst1mgCK2R
 0pWPjUN0CPcEz+9TFCdMmR/jPy9dQa50mfS19KUN3ue/ofMb0dYv0AOEr3c5DdRFIsYTGRbE+p+
 36sVJX/7s3OHEv6k+jZmyuLQdgyn3FZQuR02mL9fC1RMMtMScKWW71+tiMoJ6nx6/hmCBknNKLi
 0Be1dlf/KjOAKzSQ2cpg79tct6KjnwVLZ+mJ+9Fwuo8kIfjp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX8h+XkOyz5025
 Fw9wfnJe7aYU8lwexKfnO3LwUdk6ziLWr1DwNtqVF9ilrrMdhKw+R4sQCVHHL7bdeXLckmQZiPd
 EauaaVB7RpcGsIfyS0EsSBzSCHzJ1vkSN7oznYuQla4fKoOTITQUiVS0wi1TVWg5872BoX+807X
 uftFJWcWzpbfoJC74Q+PHI0NzsvyLqLlYRvN0pKW4QVRS2g8GHZ20lZuS6nCRmT7nXSG1Bhf8HA
 pVFRDqETWZZ87ZINCNnscc/cAQp3YP6kdnZXzf2o2sBtnVVbs3ZbqaoST20o66l6bu0WHPYuqpS
 C+dodff6fLKYg9YPlB738XvZvMvzv1rjlvIycieVN/sbzO+fIIqkTUetpSrR0GamklWPYds/yMX
 npL8Qky+tj6IDjWU8arfD2LQD0WcyCRmD/z5gCHDITMZquJV/ZZ+tZFrN/pXaeSd4FKzK6WjNh3
 N+0s+y4c87tAY8Cb93Q==
X-Proofpoint-ORIG-GUID: K1p9je044yvjbpzgnUPa2mPmoGeO_Yfy
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b30ccf7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=f63-u-qYtE3WLQOrUl8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX/QxUD9APXYD0
 MfsIFbWERFPeZS69wsvvkdflS539KSMM6s1+6kR9aO6pcMnbi+gaQRuV7/iBnneYTNQlX16ExPk
 1KOGuOd83j7Ui2arwypkjEa+pdyEVl4=
X-Proofpoint-GUID: K1p9je044yvjbpzgnUPa2mPmoGeO_Yfy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

The SC8180X SLPI compatible is documented on its own, but nothing uses
it, and the SLPI has the same PAS interface as on SM8150: the same PAS
ID, power domains, interrupts and crash reason item. Make
qcom,sm8150-slpi-pas its fallback, so that the remoteproc driver doesn't
need a separate match entry. With no users of the standalone compatible,
this doesn't break the ABI.

The conditional for the LCX and LMX power domains matched the
compatible as a whole, so wrap it in contains to keep checking the
SC8180X SLPI, and drop the SC8180X SLPI entries the fallback now
covers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml  | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
index 5a7c5f8c92d1..246795a733ce 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
@@ -24,10 +24,13 @@ properties:
           - enum:
               - qcom,qcs615-cdsp-pas
           - const: qcom,sm8150-cdsp-pas
+      - items:
+          - enum:
+              - qcom,sc8180x-slpi-pas
+          - const: qcom,sm8150-slpi-pas
       - enum:
           - qcom,sc8180x-adsp-pas
           - qcom,sc8180x-cdsp-pas
-          - qcom,sc8180x-slpi-pas
           - qcom,sm8150-adsp-pas
           - qcom,sm8150-cdsp-pas
           - qcom,sm8150-mpss-pas
@@ -103,7 +106,6 @@ allOf:
             enum:
               - qcom,sc8180x-adsp-pas
               - qcom,sc8180x-cdsp-pas
-              - qcom,sc8180x-slpi-pas
               - qcom,sm8150-adsp-pas
               - qcom,sm8150-cdsp-pas
               - qcom,sm8150-slpi-pas
@@ -162,11 +164,11 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sc8180x-slpi-pas
-            - qcom,sm8150-slpi-pas
-            - qcom,sm8250-adsp-pas
-            - qcom,sm8250-slpi-pas
+          contains:
+            enum:
+              - qcom,sm8150-slpi-pas
+              - qcom,sm8250-adsp-pas
+              - qcom,sm8250-slpi-pas
     then:
       properties:
         power-domains:

-- 
2.47.3

