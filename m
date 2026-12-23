Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797984504;
	b=RDT2n5LHtg8IHoJ1p8TSp2+T9zzDvtBMo6/ap8ZhtdwADsZu1EUHqs+oK20v4KBdFgh7
	 9Rutx5f8QgqJ1XC4HL3RdarcDCy+mJD+uMjj+Qd7yffcaGjwTSyuMGkI+9XBaPo34CQB/
	 4jfo+8Aug84TussRjzpQSaOREhVEfs0C+Y+bPkKVUeefiG/299GsyIgMUU5vTXCjHtllM
	 OYWTK182FiK8yjtc9XYwO0bvrK/0J2EjoVQLYQcIcs/XV0jBtAZj4onf4R+OXY8vUeb4X
	 cF5S/qBMwpI9Cl1c3PPJzWOlk6tbHFRwoRvq8td2y/uxLIZ+fKmi6X46v3qJb37HkxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
	b=oWpPh99aE3OBKy4ua0NTE4U0WLxCE8s9DoiijgHtB9VVRba3fYatMdx6lh7+cgaxjObB
	 WXxm2bpsmUEEWobs3sT2gasiJwU7UADo2NzDjKA02kfnWi3sg5zTlgUK61UnupbJsAF+S
	 6MYRg7MwGGT4t6E6o8keBFu40jfMXNW7tV0CgpK0VaJZTTK0ivHn6JUVjw34tzO0t3uN6
	 jjVQFMaClAl/CNojSEH7QY7XIFcqguF8EU4Z2jqa7uIZ7UyPf2QRFnXiXain1Ayubv13W
	 KwGFFhzB6Uvul3T+YF9IKoThryrha+H9sawP9hJJxCVjRZLyD1fd8rlmt0Xe8oCPcEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=enser.io;
	spf=none smtp.mailfrom=enser.io;
	dkim=pass header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="J3Qw/bNx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AC1606A333
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AC1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=enser.io
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=enser.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J3Qw/bNx
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-680c4c4b688so188145d50.0
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:08:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797984498; cv=none;
        d=google.com; s=arc-20260327;
        b=JPo/jpsoM5Gq91MgTO8pjRaqMmwECJeXz5/tozwJ9gxUAYR8ugnEVvPkinkLajVVbB
         2lo+8Dq/sPEVKLMyO0B8Ua2CVYCZCXzw0KB9ydJyadFeu0TX2ekwqQm3BL3bqdnXNbQc
         M386oNz9o68yzmeCnhwenax50kEbCxC64FP2wWykw/m/dGI3wMdVkywM+Q7eCsf8RTo8
         PDppj71GsClUKKBHYpZOn9NHU9NfOERdXoJl4Qsm6289oItSNtVSX2MnSpYaFTtlE0Rn
         FTlij42D6NvALONhKrHbzavqAqnoJ7FVkp5gS57AxslQ+9a3C/zwnBql7P9qV+sCFKIF
         8nrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
        fh=aZkqYnvBk+4MfFcvNePYmVsPXJ9rWJByPq+BFiYZ54M=;
        b=Wkwd8qqNs6yI9Kqv/qSb8r0O/mQZPOj1PzKO5/ihav7Ts+M1GV3SWIXAbi4Hl+V292
         tP0MAD6oJvHuKzaGArzPuTAoUc4iznqd+Ri8cap/dd6zjlTVcReYpOti5ije2DiV1dFt
         U8ti9flwec8aJTZ/tRLAvGJHJnIC9QsSljY4dEkHfm1CEha9tK70UoVFU2XDzfmfOK5E
         ZioNLvzaDGpUr+K4lz0/dCNHgzqIAPD/KpeAKgqvHSEHdjytZP7yRSjxtrVxIp1+Uzvd
         Xjnf2/tUZrQJ7B4/wVuDhgCeKOxfnEDgif4Lpot3fsTGx9LJ+lxa6uSJJjT39fJ6GYOh
         D6YA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=enser-io.20260707.gappssmtp.com; s=20260707; t=1797984498; x=1798589298; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
        b=J3Qw/bNx0iHtSn/e+jab19GzGyM2ckrYiRJ1X4uPpcaqdAHXv8AYvzpewgmjmnyetl
         CBevVCLWmYz7cdSqoqOBolIOlP2ecRvBF5PuO2wMVPYWzPgq2LksEDVu7IFB9NkKHKCR
         HFOsM8dFV+VqHfem+E+MZXWGlWPid7ze33kmb8KeUobPTiZtmY93q1Fky5+4V1eKHsFG
         fsXD3oRuvBJrLLwG+OyvuJSw6A5oH/yJBU2aTZFya1VpdrmW1zuYFhCZGOxv3XpITscC
         msW6OkUSjfydV3pVxLjvQZicVGw8O8JQnb3nyPStfwW5yk1GOI1EGOX/SLw+e7PWYDdl
         SMkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984498; x=1798589298;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
        b=AF6/yZLcR/7RysQIYHfW9dCFE3hWFclnpwAKbxUrrEPzVEpGjbW9FLx7cZ5K8HYYU6
         NG4PoCLYOhFRoRMg2UNHgDuPTa0MT3x5v11Q0BHsO9JboejbPotJJ8SdMTrypp/uZ/wK
         QFh97hTm5Z4WA7/ee/FSlzSyIp+rt5sY9VRqWlNfxgV8/IXF9dT43i5RiwhB+Fi5XeLD
         Zn5tK2d/Nd0LKJh7mCxtNgzEI+9xySRIyDFwsb8OrnBMeUpvzXOrCuBXRMCvd/Htu9fX
         tkLp0R2FknWh5GZEteEoMbINuFFGIYa4d/ITsXhf6TPTZ0V/NCt926xeMiv0Ke5KT4f8
         RtWw==
X-Forwarded-Encrypted: i=1; AL+hErHXodGco/gkBGjCWdWLPVez7VjQc9WHAXE12yUXXPFTtvfchD0ulgBh0j2HjOvRAcgQZQ2Ipw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGcWRHk396sbGvlesJR3rdamO9LG8eGT2I0CAzrOeikNAPreRSY
	UonjXmcisYZfa4XBntGmJKzSUeG0oUMimprSB2yDetB8FGdJI5HDJvDz6TBrCyfNXG/XTpRTqTF
	ZiXJHxiWgBk72iq8z6hmP20uVo8h/6s8qvTWuBjnq/g==
X-Gm-Gg: AZFdTZdDS7WvvcsVlHG/+uaIo63d9tmsLApYbFa8nLTcnFcA2CPnI54ncF/LLOeQvNh
	g+BhGxHEpVdadnoIOsCaRnuTqLOOYHgHXFk2WQzxNApuzzI58M0HEDguAeiDtfqcVENYRmj+F1e
	e3aMW45pKnEChIuQWIQppC8oIZYX6dnjEzV8osyYmMnLE8tFehzyZCZAXHhydOsoEb1BRyntWMg
	9ZTTt2D6r8+wFOI4/UhkUltlro1EnfouIXlYDADvcSyLsNhBXiRiyvOYYCbDcjPnxVzH+OQ0Imb
	qcxsNvY+hUfe4U02TpSlvErNbksSfaJMvvyB2j3d0q6OZhsCXqtgdKUFVN2/HAkFAhhVHBLZ3QB
	CvRfeF9HDGtTHjBubsP2mQ5K9JPa9GE9BFV0aHy4xZ2I+jAywO9GZ3BBCYQ==
X-Received: by 2002:a05:690e:488f:10b0:682:6f2:4cdd with SMTP id
 956f58d0204a3-6820eb75207mr1954160d50.5.1797984497656; Tue, 22 Dec 2026
 16:08:17 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: EMCP333 <emcp@enser.io>
Date: Tue, 22 Dec 2026 16:08:06 -0800
X-Gm-Features: Aa3M54rBKKWrZlr3xvWgb-YRu3E45XztbRMAdq3LjPXW27ZBvhzSbzOYQ36ik_s
Message-ID: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on MSM8974
To: dmitry.baryshkov@oss.qualcomm.com
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com, 
	joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, ulfh@kernel.org, luca.weiss@fairphone.com, 
	iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, m.szczepaniak.000@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
with next-20261221, your a3xx CP series v2, the GPU enabled in the
hammerhead DT, and some unrelated Nexus 5 fixes.

Display works: the DSI panel comes up with fbcon and a Wayland
session, and it survives s2idle (with an mdp5 resume fix, sent
separately).

The GPU works through its SMMU, but hangs under load. 30 second rounds
of glmark2-es2-wayland at 800x600:

  glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
  glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
  glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)

The GPU SMMU reported faults on two occasions, each followed by a hang
3 to 5 s later. The first one:

  [ 1142.074228] *** fault: iova=         6fefc00, flags=0
  [ 1142.074285] *** fault: iova=         6df9640, flags=0
  [ 1144.944635] hangcheck detected gpu lockup rb 0!

The other two hangs came within 12 s of the second of these, with no
new fault. After each recovery, adreno_idle times out:

  timeout waiting to drain ringbuffer 0 rptr/wptr = 0/1682

Runtime PM seems to make this more likely, but is not required. In
earlier runs without the a3xx series, 6 of 10 rounds hung at 66 ms and
0 of 16 with power/control=on, but another boot with power/control=on
hung twice without the GPU ever having been runtime suspended.

I have not found out why the GPU accesses these addresses. I can test
patches or collect more logs.

[1] https://lore.kernel.org/r/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com

Thanks,
Erik
