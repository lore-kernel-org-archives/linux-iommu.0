Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144314;
	b=sAy2zJq18vtT8udTY24U3V0i1btuOQvvIfvSk0n7Fb6S7We3jox5uhGdYn7S1NK4JTGn
	 vtcnvJ1l7OFzLaqyFS0Ocv6sHQ5WGMliX6U/RYdp4d8a7xQOt+PBvpYKxwJnDtg71aP3f
	 SvJut7BqGBDzNLN37sL/p+kOTGBCKE8mxyRPm65KAWivU+HH9ojLuqBoGKbVgtJPehI27
	 v9v/WooSQFJmXOhoTSZOx6vqtu1hSDSP+CsfdaawevA/qKhT2KXSFiaZmbfW2hDiJv7G9
	 CjRRYnVQxVLJPyc2pZlRmn4dOkB/jGa5/LkyuFRu72j8dnINMjh2ynOlfRsQa+wizUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ptY1n5lii72N0978cNBJQHxXClSSTBfkS+m/uB6NW+4=;
	b=h7RMoJSH9+6mm1fA6sOoB/hN8VlggXf9z+pmCCQi7D9Vz4jiqp+Cc8CcDQ8RrBEjvu58
	 LeshiodgQMn060z/oT7ZXMtQmBQ34yDKIfHNeo81ylRPKkXkUpgHY7UTGpYq9UIGYFi/f
	 h3mXTDJPKiMVpwrVHus8zJ2YYJljCRtQM3M1AqunHE+H4mLYeUIeBKBiBRXkjjGZJF5tj
	 mGe+RPZCzMC9mtkmR5EUaKYb7EUR6g/+ipxr8EwBD5cYg8eZaYkhgdr/6tO6Q9T+sfEY9
	 AASier81juj12pRzuVblRCW8ks2Qtp0SqZcp9qt9HsWB2XtM6luA/CDL+Wq5lkyTQtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGaMMSzF;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC66D606A31F
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 20:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC66D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGaMMSzF
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7a7d28898so11269455ad.0
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 12:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144313; x=1798749113; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptY1n5lii72N0978cNBJQHxXClSSTBfkS+m/uB6NW+4=;
        b=wGaMMSzFNkbGsjityO7+t7wbNJ55HQej99vGQS642+ob7/QKMte2BE/6/htYPI7K+3
         QROs5kJLWdSxppmTGu4U6Z+TJlyI/Z25xKJ1xKLmoIsH+KDAfliIz3ePe9Dc7DSMMHhT
         fD0FusLqyAmAKifhFTpK4pRIARUZDtEk4SJZCUd8anGcXjeKUw1jYadcbTZKxE1q7nQp
         OSd446BEm80WHaOCU3lusZJb9fCT2yFF47FXZDHgP0GvlaIW+G5pSOnpbnr4vPm0dz6O
         r4VMbVg8M5Y4CaDIiL01xd4S1YUlnnGI1tuYad/Cg61Id37HL3MfjPELdAbrQtDXiU2n
         /TDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144313; x=1798749113;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptY1n5lii72N0978cNBJQHxXClSSTBfkS+m/uB6NW+4=;
        b=XUb5vfb1VZBdzi9ibd2lpVxdE7GTLxAlY5HQmx55nUnq38L/LFbxyPkpVmcB/bEUHX
         8m8PlRCwL0ybPUsFcIlo1m6Sub2QvOYGbOvgbUbjnAp+8lokSbjqFn3AiKXfFXARRG/D
         zIXEo84XW4L8rv+tJU6NBXDrBWEuSS51WxgdqSeFrBmVDvRUavQyiTMkJauG+aM/DcwK
         I0pbsrIF8vtOlugLi5WvFTUlvZ4K/zESMW5VY0NI0mFVH/D0YxWRWDpjWa6HGqBrEpDe
         3ZEtLtd3Bje4tdAMJ51etLD8XJ335uMus7o6CZNfkbQh4mQcdazmo0lWV2yXyCep3KW0
         nJTQ==
X-Forwarded-Encrypted: i=1; AL+hErH/YwOz4SzBeRG6G/i7z844NcIjP741xwQ4vilOXB+k9UeO36+8jIHtg19PtHNL/DkrFeYYmA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGqRqyv8nhXjrhtildFNsWP+C+sEJKi7jbVw9K7OLJjT7D0hiTC
	3yRYsclYgkjBcJFJYoLcbXmkhJMq3ov7jamTjK34w8sP7g6B+rebm8zF
X-Gm-Gg: AZFdTZdaeaJTwUpnsMTVl4mZc6i9hye+QOVfsGK3B4YKoDf2f8SejhWTeysSG/uEzhM
	KzG1F4buF7O9R67rkL18xA2bBv9XkGk/UIcz9vPSohd4IQEM05sMQPXF3L5XB6hPaTr6mNmNoDg
	+xtLiyHAAmjpp7ll7gHPQEBVwPSvEe1SLGPoIdSzHx9q+5TyliUbj+MCtJ6iiaQ/H+4UemOa6nO
	5vKAJujDpaOIfj3SB81K28DFbIeGtCFZJkzEsckPM179xSsNBnSj+aIg9/KHwA+4zvI66RtYXrC
	mn6L+20E10urj9WErlKUK5Rc3HABodYV9Md8QJbZpsQYU8/f6yD8kYR2xCF8H+XUEs7fonetD+T
	ygtnJhV7tPQvXazN3hufjNFYwSnzq6ZeqdqzyTt38hCHTtpS50VsK9jeSe+xIctmxqYmmNT+pGC
	gfRuMNGg58Xvgmf++TvH5kLpKHhJMcE6GQrC2D51KCRPxAc3kiZeX58m+W4NkN1vIyqfQISAaJC
	P2U9brU8bSx1huBTOX1DBkDL0nC/uupITPA1cRJiuWSHvc1qryrnxnuLRUk2Q8P/JErrpLUIQnT
	nok7zC9wt0PnZpSLI+T5QzLtEcvXeHWCQEpyzu0tr3KRi2LUYAcOSNay4EoVFY+XOjRRwEzFbPt
	6NIqHg6TxYAwcAkPhJvdpC1JdnkeJIYZ2xO8ERSly
X-Received: by 2002:a17:902:db0a:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f7721278c0mr98012425ad.31.1798144313331;
        Thu, 24 Dec 2026 12:31:53 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm105409275ad.16.2026.12.24.12.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:53 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 12:31:41 -0800
Subject: [PATCH 1/3] firmware: qcom: scm: add
 qcom_scm_is_pas_get_rsc_table_available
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
Message-Id: <20261224-mica-adsp-v1-1-798e8b7f7390@gmail.com>
References: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
In-Reply-To: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-remoteproc@vger.kernel.org, 
 Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1774; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=/BVYqtQLKIPQumewPFFq6fb5WcXgzOIqilnzMmsTQjk=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jSZSbpf5Nikvm8awSCHkVe0n7vt85gkPw343H75ud
 7n5zumAjlIWBjEuBlkxRZadSp+/BmYUXr4j3LgOZg4rE8gQBi5OAZjItf8Mf8VvFtj4nLwjcCRx
 RsC2Q8V3Xny3ZfhW5h0dKp4Qm8hyfS3DP12fM5xJvkr72CdtY2wUFJvzzEnn5lWXxsgnd833GE2
 azQgA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

When QCOM_SCM_PIL_PAS_GET_RSCTABLE is not available, we might need to
fall back to IOMMU_DOMAIN_IDENTITY for iommu.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/firmware/qcom/qcom_scm.c       | 13 +++++++++++++
 include/linux/firmware/qcom/qcom_scm.h |  1 +
 2 files changed, 14 insertions(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0c..1da2bc5544243 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -1038,6 +1038,19 @@ static bool qcom_scm_is_pas_available(void)
 	return true;
 }
 
+/**
+ * qcom_scm_is_pas_get_rsc_table_available() - Check if PAS resource table
+ *					       retrieval is available via SCM
+ *
+ * Return: true if QCOM_SCM_PIL_PAS_GET_RSCTABLE is available, otherwise false.
+ */
+bool qcom_scm_is_pas_get_rsc_table_available(void)
+{
+	return __qcom_scm_is_call_available(__scm->dev, QCOM_SCM_SVC_PIL,
+					    QCOM_SCM_PIL_PAS_GET_RSCTABLE);
+}
+EXPORT_SYMBOL_GPL(qcom_scm_is_pas_get_rsc_table_available);
+
 static int __qcom_scm_pas_mss_reset(struct device *dev, bool reset)
 {
 	struct qcom_scm_desc desc = {
diff --git a/include/linux/firmware/qcom/qcom_scm.h b/include/linux/firmware/qcom/qcom_scm.h
index 48e627079e978..e1d08a062729a 100644
--- a/include/linux/firmware/qcom/qcom_scm.h
+++ b/include/linux/firmware/qcom/qcom_scm.h
@@ -60,6 +60,7 @@ enum qcom_scm_ice_cipher {
 #define QCOM_SCM_PERM_RWX (QCOM_SCM_PERM_RW | QCOM_SCM_PERM_EXEC)
 
 bool qcom_scm_is_available(void);
+bool qcom_scm_is_pas_get_rsc_table_available(void);
 
 int qcom_scm_set_cold_boot_addr(void *entry);
 int qcom_scm_set_warm_boot_addr(void *entry);

-- 
2.98.0.rc2.307.g244b56dba8-goog

