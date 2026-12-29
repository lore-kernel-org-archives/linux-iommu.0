Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507922;
	b=NXB+mOZjJXMOONvdIEIqeuMgmYy2FgkHwiJ30xw7u9QUH/IOec6YLNyuZQk26+nx5V95
	 lfUN5/C7obZ9Zr/tPF1czOGJxUYEljEvyjOoJAGzS5STiuET6OEXiEOK1gjoikhx4XHZZ
	 oWOnvwGzNDmNFaaRPclPoEs5+9QqHEDMHxog9ByWQmNZ4ksjODURjjUVFEVUYtoS+uafO
	 Htpb9ANswo1YQVwGWVaeoJsUxTIfTeduW1rKX5lMQ69aNUg+SMmQvIJFSCbX9RBFdCof0
	 MSZ35FgJJl9qvjVry3zrcs8GJLX56uiUMqxasGlAh2o/vhJOErnGnDZQCVtzaIaxoGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
	b=mP1RqVPbfcbuk8DLSqGsyn4vAhz1wJ8nm3tuxX07t6I6LOszCquNKHB5Uu+m9Q9Lv1lp
	 oRGEh2F6OKaM6hMcfgGczV2yZd0xs33KVrAy9oQaZyS04bDf/A8b9KBE72rze+gZUZbH6
	 SQM31RuxFSm4L/n6/de7YEjG8JPIcljWlQ2HBRO9Xx0a0f/3Ml4IVdrx8kwZG/XUe/cGD
	 K4/0Uf/2ItFA1FcAyOhddf5VGw7MA+otVXC8Zcqov4D6urH1ZPQzexr00ro/MDfuhjsnB
	 CzuimDUFaRSK9yYbnekTtL/HSNC5iyL1dVZ0wgXrXPMxSVQm9C/cf/1iqAoSF69t2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFUsk55v;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB02606A683
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 01:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB02606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFUsk55v
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso1055716b3a.1
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 17:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507921; x=1799112721; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
        b=mFUsk55v61jd6PYhwNhtDFMJykeRSp4YLLAphF092scYIv7zdQyityVD4FzQGqBLmx
         nOXGBvKvg3K+Xtpls4q/MAB01tggBjMPmKlL5zDoXx+tEM1uMWpwUK8E7op/C4tq8SXy
         hXuWyfBl947veg/FIZ4FYIVXpC1tr4utk3BaK4J7+2SdNcAF01YLeDpUO9rKO41x1XaV
         JZOEkKKj/N5t+x7ansjqphWqk5geZQi6+VMpqyyqJG/AXsSZgAQASd9+VeEUFFkKSBEo
         fdygZmMuX6LrdtgX7hXBgUxlVFIiWPbK84eSFGHflqKkSYvP5h7aX2ypwH80iNH1aEeP
         Tn0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507921; x=1799112721;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
        b=drTMOUNXhFhUvnyWzRlZP218NQxj9EQl7P6JUCDbL+0PMJSkEf+NCqFhHXkEIay2ej
         CHomsTRqpA5qa07Z4cRsglh4by3gUF7pEn8pzlsKXBQdPLuITrIG9a41qRSMQa8toGVe
         oiUB8rhK8AEtnUUCnsCR+K10uT1Ih5wmjSunx6kO6/zeeLB1qen4fMagNAGJ335qr/0U
         dG4zNCizLuuGbQW8dfdCcRO4VBAemPQWbEAsXQz4wWMTJmOAWvlN+pChQzX8460RK4LS
         xbS5gl9zgiwXpMjRkbMdh3BsrmQQJU1MbXiIVKuZXNnecAsqXf/Bk12lkwYnX3ib12i6
         H2EA==
X-Forwarded-Encrypted: i=1; AL+hErFVZ+bK9TjLD3lTp57NKe5GRKpEX84azlsJABgRMbRd3hqd33mnYSfQYu5YA2T+LgsG/Nladg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGbIdPpMyYAsy8a1Yq282HMTNeVA+eeucfIQWFq3a6GXmTRuB/8
	I1orlkZ8Ko5xRqa3L+S//hzXgYgYcRyMbKC1efpwr74gpj6+NkZyBsk9jRWoN8RSysA=
X-Gm-Gg: AZFdTZcfH8EjN94yLuuoRoMQdidpucIf8YKXNnwirTr6w9uDifMkZ/n0/oTzAGhgNeQ
	zkOp7MG/h9FEV9Z2wKT4fzpoypwDvdSj6rylxBTfQaSHSizyegoLmE5uPLoPmAD/06E1fj4s3gK
	rfWDeayPxNi6lQhG/gaRv8HyaKFQlsXJjvVplCBhSLPOxN5Uldu9LFCmNT7h44sAs5G6yRooy6/
	dvmtgXsLK29VKn6QnSk6CS1dwQL0kxqgrsruMiaO1DhuUGsphutiDN1t8L8tSE8z/zP1khe6IUo
	LuAbHb+GjatYopoxwQNb0RX5T++qbsL2cpMCPBHQw6YDmbuy0JxSDDX4ljibBhSxvEYMqD8C9uJ
	zu9itm6/y70qztYsUcdcFtK/Scv/1iqxKE/Fwm3bGBYxGQ4Jq1Ps0QnO1zoeCcSH75K3s2Mqv8C
	LTX9IEVNOYmztrYshU/4429ExYBvcfEASe/n/I9Z5b37iEQhtA4uFS9eFeQiu3TZGR4cSrXG2oi
	UFmKgNloiOrR8gFyhEkOhQRseqwaBfmZCvr6+VEfihLTM46ieHubJMMybMi6m9JXZhoAm5oLwIW
	GJG53tNKWQa8/KEJkTDQIhWF7hiZTrXqtsgTd/Twc7YqMy+Nh293jBc53ODEOTs6mPMl8koPgQq
	425Ejg9O+WiUkFBnO/5O1vLrN/dfQpWdF/D6A0f2K
X-Received: by 2002:a05:6a00:b52:b0:8f2:3cd9:c2fe with SMTP id d2e1a72fcca58-8f274c0a284mr17299596b3a.4.1798507921222;
        Mon, 28 Dec 2026 17:32:01 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0efesm21000174b3a.56.2026.12.28.17.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:00 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Subject: [PATCH v2 0/5] remoteproc: use identity mapping for Q6V5 on x1
 googlebooks
Date: Mon, 28 Dec 2026 17:31:38 -0800
Message-Id: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAHoNM2sC/02NQQ6CMBAAv0L2bE1bCC2e/IfhUMoCayyQFomG9
 O9S9OBxksnMBgE9YYBLtoHHlQJN4w7ylIEdzNgjo3ZnkFyWQvKCObKGmTbMLNeFLkotS5Vz2P3
 ZY0evo3WrvxyezR3tkgLJGCgsk38fs1Uk79eV/91VMM5UpVE3qlN5xa+9M/Q428lBHWP8AHgRS
 cu0AAAA
X-Change-ID: 20261204-mica-adsp-384846826730
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2471; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=9fLgdlUFRqh3NlUG7Lhg4Q3IB7uuTqJpOPwAgWJFGO4=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvL1q/noJLeGyDJkVIkxphzrWXj/753mR5vK+2Vyam
 YEGS2d1lLIwiHExyIopsuxU+vw1MKPw8h3hxnUwc1iZQIYwcHEKwETCfzEy/Cu3mbWZq+XIibyF
 DtpbHuu67vgc5MfcZKx03axgEUPubYb/bnEz9k7kFr5wbtvcTKOcB/elPv7w33f1wC2Vw0r/qi8
 /4QUA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

X1 Googlebooks boot the kernel in EL2 but the FW lacks
QCOM_SCM_PIL_PAS_GET_RSCTABLE support. We have no choice but to use
identity mapping for Q6V5.

This is the main quirk required for X1 Googlebooks to work with upstream
kernel. A working branch for Dell XPS Googlebook can be found at
https://gitlab.freedesktop.org/olv/kernel/-/commits/mica.

---
Changes in v2:
- make qcom_pas_ops.get_rsc_table optional and check for it in
  qcom_pas_probe
- add a fix for commit 5bdab8e3f7651 ("misc: fastrpc: map ADSP remote
  heap into remoteproc IOMMU domain")
- Link to v1: https://patch.msgid.link/20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com

To: Sumit Garg <sumit.garg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Srinivas Kandagatla <srini@kernel.org>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
To: Arnd Bergmann <arnd@arndb.de>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: iommu@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-remoteproc@vger.kernel.org

---
Chia-I Wu (5):
      firmware: qcom: make PAS get_rsc_table optional
      iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5 in EL2
      misc: fastrpc: skip remote heap with iommu passthrough
      remoteproc: qcom_q6v5_pas: fail early without get_rsc_table
      remoteproc: qcom_q6v5_pas: get_rsc_table is optional with iommu passthrough

 drivers/firmware/qcom/qcom_pas.c           | 15 +++++++++++++++
 drivers/firmware/qcom/qcom_pas.h           |  3 ++-
 drivers/firmware/qcom/qcom_scm.c           | 17 ++++++++++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 drivers/misc/fastrpc.c                     | 10 ++++++++++
 drivers/remoteproc/qcom_q6v5_pas.c         | 23 +++++++++++++++++++++--
 include/linux/firmware/qcom/qcom_pas.h     |  1 +
 include/linux/firmware/qcom/qcom_scm.h     |  1 +
 8 files changed, 79 insertions(+), 7 deletions(-)
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261204-mica-adsp-384846826730

Best regards,
--  
Chia-I Wu <olvaffe@gmail.com>

