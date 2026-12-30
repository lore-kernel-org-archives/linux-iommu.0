Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611360;
	b=uIvjqCZEWGNYHHRt/v6iL5vgm9WreC6ysV2x+Kk/Rp9EYwdk+9nb7xqc3KytA1lbw0dl
	 zRYjj10wNkHz7juldFTc6iH0A+7yOlrgOx4ci6aFtn7++h7beQSSwZPPzQhS5vKhlxwa2
	 /zep4XQiz3zc4T3O6dyiA3IMMYWzWUvQFkUcWpuA9PKXEu+VdXfIF2qMf+OlCPD3L01Qh
	 vykSurHMEj63UXLOIvaI0owz7USVRwAWEA8TnG76HH3BLZVYQWORZA1fff505gKPCw0hO
	 ktRabooFziLmXfD34InbVIxEr781DELy5beL8l8zf9/ucTI+V5gKcjdXW1d8bwEoQUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=;
	b=VDu9tw+KVIgDcy7KQSIz95TATqF8VMak+IqRVk/1ByGjgx28JUrXhon5D/3QAYAVe8Np
	 aN2dmrkllWamHCbnRNKk5IfuoaUXGlh8fYTvk368oAsxrZyTq9Smu1rzEcGDlU7iEqErx
	 SaOrm27qTIkh1gBeyVObLYDQU8qgksFYXQBRSAdjeMOmkwdFlPOa2cckBOTyUXQMEi557
	 J6NhP0QLpImvLVencVTPNN/vRJfHt+v54Pwo/V3qGbnvVc5zIpLFIIk1rRq0kMqsdnXZf
	 +zjNITsXHm/SIMcs9xxMMWh4v1IIe5Tr04cX0FhCt9U+qJ+rs9PihftCuQFjUiwJj0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gd2fpZ5U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ju4+EJZi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB369606A686
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB369606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gd2fpZ5U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ju4+EJZi
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbeEK3092652
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:15:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=; b=gd2fpZ5UabO3FiRW
	5lj30K2FADLEog6lwD0S0VVYlmlLLM3FbgfMe8uEpyfOArtlrv7ehwS7/757zRcU
	mq/sb3/g+tvNgSTiz3dakO4ZsLsCCRv+X84wYFbmksBSD9OSiGFe1whW2pGKQrmo
	xNtdWuCu8HjsR2DUUtDhIZhukf4WHSLg9hOe1kRQhnkd7b7+JI3fufT+fA5tBCXk
	6wjT95zrIdce9he1Q86Qe2S8vcNihXPaGFPykFD/JMij2FT2jEiTUC7nczBDPFhB
	yO/zKodLMrwUXWk3x6HIxYqwCa/jo2TUZsB8vU45VNFDunghNuDjuUNKrNe65sgd
	cqjknQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawh94p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:15:58 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc4d101c94so2778596a91.1
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 22:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611358; x=1799216158; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=;
        b=Ju4+EJZi21T9K7pdRPt1LWc6fm59h0MB4dXYcjeRu4WeTw7i7V1sHev3rTGO1FO0TI
         CjG85XaviVdMQWD3JQsUbOQFVING+cuAU2u+Z9/lz9cU6OV5/aisj/JDXeeKRPspuEZV
         s/9N97OfVIvucTM2kbmk50gBy2xPUpt6um0foXILl0/BiIlc3vWcQOyqPfnseuiLQrij
         ujgKJtHVWeJA7sE/sz0+SISvaDUObm8A9eJ9pfHhtjSttcIolxpVXgRm2mnEtK07Qm2V
         XDhvarwIFerB3GjDpqoxiUOl8OI33D8PAXo1J7XO5uy3jMJWFbqIvK6H3TmrcmpTRPRq
         UAAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611358; x=1799216158;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=;
        b=x0Y3zdhnRrbwLVrADeHKHZClVZeRn7SFt43lxMQINSubuE/BzMAaTJJhXdZXm/QuUg
         zcRrZxZmNzveOcE8BQNXnbUqayvNmg4il42K8XWRidoqdKBuwXgGv4stlaOEge+/NxXJ
         3/tjcnpts5fyF1EDCWNwNYh6bpc3hm0ajmnpUWRu1mykNB7yef/OB1geO5wLAn96tSlx
         ef9s0pdFr/Vd/k1gS3eZHwmZwIZBBgyg27omRY9dtxEJG6lUBTFooqzUHdVnXp8qEFAN
         QFyek/jskQxSNlaD1XENZsdksZhh1svP4lZZ3+o0ZRLs+P2QK65vGNgzZE6F5IdEeCTZ
         oPJg==
X-Forwarded-Encrypted: i=1; AL+hErEgR6TWoJcFDbalK61faZQGB45Q5la2CArve2/bbqjnzWmsIgA3Cp+yY2ld8fvfoFw0BJO5VA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEDsbcIf4iTeXQeXgAJxjxJTFv/XC3VlPi5u8iGYqsSFWv8ZS9f
	q+o9JU6N01lfSEGbhpbWBIYi2G5HlQvpe2w1n3XaMIiG0RIKD6R5ebXD2NkaXrbrdpkaEtYEwOg
	RDMVgZHs4o4M/BYkHp09QObeSYWXd9V/ix58g1S2M46pIRu1Df6B1jVM61A==
X-Gm-Gg: AZFdTZdKMKZJ8vPIC5yL3ciup7CtUleMILfOxcmjV4DYT4WEGWxlt1wR2IhJGHIcKip
	Z6TIVCkU3BsUjoJiAKGIwxY0DIR4ibniGww2kSQcvqxLc48YIps/6g9Sq8wDEatVK7/PD9NBieD
	wXcmyfPYfSVkvc9z1OA106pKjNTDUCcQuEyUs+B4uvhl37cOd7SUCBk0iPQ8JYyM5kpwuywc6xK
	tYFtAXcf7C1wA0t1juPYhcvUAQKS1cFj2jN/XW6T+piIS3CmMlw9kTw+UWPXccz+BYzF7l5+OBD
	CnB3r/R0idH08iZh2+HTSVg4Moc0WyxtXPFnOC5qbhWx+9fvH3JScKZcUUFyinJcx78IJXK7MfU
	IdIwIPMpkSgaNCjSZKj1XWi8dzXj+iSWqZy7zzjfhB+2rmiiIICSFFthSy2K6i3WSnE/IPrXhAI
	5FU0zVgLT+eyEg80cjOx8=
X-Received: by 2002:a17:90a:dfcd:b0:3bc:5867:9cd6 with SMTP id 98e67ed59e1d1-3bc5867ad81mr8971168a91.12.1798611357932;
        Tue, 29 Dec 2026 22:15:57 -0800 (PST)
X-Received: by 2002:a17:90a:dfcd:b0:3bc:5867:9cd6 with SMTP id 98e67ed59e1d1-3bc5867ad81mr8971112a91.12.1798611357296;
        Tue, 29 Dec 2026 22:15:57 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:15:57 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:51 +0530
Subject: [PATCH v5 17/25] drm/msm/dcp: Integrate the DSI bridge with KMS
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-17-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=4300;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=9rfSOKEgU75rJDhlA3Hby3m+G6O8sbFLSyTjSFCaG8c=;
 b=oS59BeThn7GdJ4Vk6dum1YKINauwIifIqUyRrr5+zJdLloP4F48FYOONyaAuIvlFcV8qDbWbB
 lAHT+9DJ4maAifTPJKThnQI+k8wC+NeqCfkDllI9GbD0wcDs7TDqItJ
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: 9x_l_X-Km_-K9q2EAx1Xbm5naow2_i7L
X-Proofpoint-ORIG-GUID: 9x_l_X-Km_-K9q2EAx1Xbm5naow2_i7L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX32GYNuoNHyCI
 x/H3BDRl5EVlR0Qt0WIT9a52CXqiZMAF1IXCd2R0Xc4xwJ4Ad6a7sJvMdGGdYZQg5FndFTj/0TK
 PV1EzPAs4Z64DtIbQ960hbIXqKhtU4g=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34a19e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=581yxh4kwjni02jZkRkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX9ugC6jKCNe09
 o34nYOa1oUDNw9w8tbZTio3jyV8HghuLsdcOBEBdZ+Ged48AkDa2w91CNixCyKNp2S7Gjw2uG+5
 20dDN39wusM0mrSqaLNhuqrNJJuZc42YpjUm8hxRihjHZ8kSBgBySyuxIVIpUdDNwuL7+UReBUQ
 FsB2FtsZrjNFMXVFIkSQx7qyogk4fwm9fGGIzS00CAcodFJLzkyFLbCu5khlSqPD1vfl3kGLR2x
 BJ9v0wEb9XFWcMt/ybllmvVu4MsBUjJXyW5R/6cH6Ieoe94xhAyp6tIbbjBZf+27eAg7bHH4xPG
 RcnYlqpXTKXSUYrYN7Gt3oM9B5/RCuK3WgQUq97x1thG8xhz7/s4v2en4wJuBrS9kzFYJ0jZn2J
 X4jmMNkCbzP+S9QM09oRJztDpZqMh3VJBX7jB7iIDvL8pN97sbCntZTgMsZrwlj9nk4oLfUG0cg
 aytpl0piCCecSwXUjsw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Connect the DCP DSI host and panel bridge to the DCP KMS
pipeline. Without bridge integration, DRM cannot create display
sessions, attach connectors, or run the bridge enable and disable
sequence for atomic commits.

Set up and tear down the bridge and CRTC relationship, pass panel
configuration through KMS, and connect bridge-backed display operations
to the DCP HFI commands.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_crtc.c    |  9 +++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c | 44 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h |  2 ++
 drivers/gpu/drm/msm/dcp/dcp_plane.c   |  3 +++
 4 files changed, 58 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
index 527a73fb566a..8b1d92f6c2ad 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
@@ -153,6 +153,14 @@ static void dcp_crtc_atomic_begin(struct drm_crtc *crtc,
 		return;
 	}
 
+	if (drm_atomic_crtc_needs_modeset(crtc->state)) {
+		ret = dcp_dpu_kms_prepare_crtc_session(dcp_kms, crtc);
+		if (ret) {
+			cstate->hfi_error = ret;
+			return;
+		}
+	}
+
 	if (!dcp_crtc_get_session(crtc, &session_id)) {
 		cstate->hfi_error = -ENODEV;
 		return;
@@ -753,6 +761,7 @@ static void dcp_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	drm_crtc_vblank_off(crtc);
 	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
+	dcp_crtc_clear_session(crtc);
 }
 
 static const struct drm_crtc_funcs dcp_crtc_funcs = {
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
index 44b1c2200aee..62b9142e34f1 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
@@ -7,6 +7,27 @@
 #include <drm/drm_crtc.h>
 
 #include "dcp_dpu_kms.h"
+#include "dcp_dsi_bridge.h"
+
+int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
+				     struct drm_crtc *crtc)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
+		struct dcp_dsi_bridge *bridge = dcp_kms->dsi_bridge[i];
+
+		if (!bridge)
+			continue;
+		if (dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) != crtc)
+			continue;
+
+		return dcp_dsi_bridge_prepare_session(bridge,
+						      &crtc->state->adjusted_mode);
+	}
+
+	return -ENODEV;
+}
 
 struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 				      u32 display_id)
@@ -19,3 +40,26 @@ struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 
 	return NULL;
 }
+
+bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dcp_kms,
+			       struct drm_crtc *crtc)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
+		struct dcp_dsi_bridge *bridge = dcp_kms->dsi_bridge[i];
+		bool needs_dirtyfb;
+
+		if (!bridge ||
+		    dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) != crtc)
+			continue;
+
+		mutex_lock(&bridge->dsi_lock);
+		needs_dirtyfb = bridge->dsi_device &&
+			!(bridge->dsi_device->mode_flags & MIPI_DSI_MODE_VIDEO);
+		mutex_unlock(&bridge->dsi_lock);
+		return needs_dirtyfb;
+	}
+
+	return false;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
index 3ea641ad21c9..13e57cf0eebd 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
@@ -47,6 +47,8 @@ struct dcp_dpu_kms {
 #define to_dcp_dpu_kms(x) container_of(x, struct dcp_dpu_kms, base)
 struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 				      u32 display_id);
+bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dcp_kms,
+			       struct drm_crtc *crtc);
 int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
 				     struct drm_crtc *crtc);
 
diff --git a/drivers/gpu/drm/msm/dcp/dcp_plane.c b/drivers/gpu/drm/msm/dcp/dcp_plane.c
index b9036209f66f..bf3a6719f019 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_plane.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_plane.c
@@ -835,6 +835,9 @@ static int dcp_plane_atomic_check(struct drm_plane *plane,
 		}
 	}
 
+	pstate->needs_dirtyfb = crtc_state->active &&
+		dcp_dpu_kms_needs_dirtyfb(dcp_kms, new_state->crtc);
+
 	return 0;
 }
 

-- 
2.43.0

