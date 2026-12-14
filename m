Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265463;
	b=unFqmJkqQGGs4Aa1fhgGj92oEXs15obh9AlD/BvCIhlNkzQE8RPiYqWFOe1Lt77SbrFY
	 pS1YydRGjEa4VvM+NedAG/tBnyhNiMo7LcLJ2fT8X2nQSg35Tdul5YXPbMPXJjTLd5WbZ
	 m31YDpbAaDaHIfq2dBB+oUuwRGRweZw+AnKuvHEJZndn9Nl3VIpw1Vo2dZKfM6AhgorOI
	 04kpy7EjSFG8v76uXzqkSL+V/mDiqaSmSTNlM9RCY8o2OTNl6W2KP9LUzS2uSWUnbAXRr
	 k443DKhCIUCIfj2I8VqykjevIjxNRS9nijz4+VNukNJPM55GpqXVp6XWFSnzoJpMBqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=cxbZ1FoBIziW/pB75VJxWViVoPq5ysUzP2Qd+GzgB3A=;
	b=mjW48YOXQM1evq37PR2n2S6va4ehSNILVGu8yIokp7OLr0js9VNiXoUGtC0tuFJO0LE4
	 pokQ2QUtPDUgByEz1Dq9hpchnKDt0TegpmAFcmizYmMBlnhbjWtDDiZNHAV4TbdoWNh3m
	 xWENrPRL1pnEtOAZnGZvNduA3lJ54jMDZ36MJTAhZB2+SqdD8jx0iA1c6h3eFgmPaDmfo
	 P8nU98Ug7zk0fEZd+xaXAkKF+fLYfmzy38XvXuX/C59KN1RsVEjXF9w7bbcvi0Pnl4C3q
	 bGb8kGlSPgiuAE2eYVgq/rpUJL49p5vJJtMF8TjwM/vG1od8bWDistjhTHpZtOF2HIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=R8KWdVbt;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBAA606A32C
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 16:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FBAA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=R8KWdVbt
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso516680a12.0
        for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 08:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797265461; x=1797870261; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cxbZ1FoBIziW/pB75VJxWViVoPq5ysUzP2Qd+GzgB3A=;
        b=R8KWdVbtLRjaXoEGD+7O3zTp9ryVGgtnwRYvO1K3/qxsXXoJGtO+7FxMAJEQt2Z+Ss
         RfPb50XYpYU2i1iR5sI7gwgm+tEiIfmhbCGzLVqEpsgOfRTninTWXAOrRaof0uL0fo9y
         wDxfpKb4ulkokXyNCXjy3M7MKx9j4+4n323d5ugmFoYw1fOsf//1Wz9rusnBJXloUSvY
         NM/+ydZF4vYCMA3LtWbySS3UXK1GZ9ACK1RX9CmzpF7bAJvCt7xnkDdxa0pcpAYncCbx
         oxId3d9oSAWH9q4j0nfpA+UNWA1ip0ilLIAiejy31/+FYkvF2Y+jpGpiqdaKWiliRaUa
         mj5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265461; x=1797870261;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cxbZ1FoBIziW/pB75VJxWViVoPq5ysUzP2Qd+GzgB3A=;
        b=dNcVq7+x4aYGxCQHVF99TTQ51m/kpq6j3YIounEkUK+YXgmMM/gJNgH2D8F0BKPRAx
         Cl7l+YdJ+bq9ap5nsKDdsF1YTwbmsVgm6IrO/LEYYFnnZBrdTASl8yQZT7F5WiZmJ90n
         avKEr84yQ3KDSiPBr+mmcES4N6u7KX07KP1kPlu2eKkEkWcyPRExT36Fe1VPNN6yfQ72
         sbKyUO9qBdgZutPSEtaixAAwBV5j1vG7YVVdgKYv51WC83J2Rsf9EqLtD1UuX1gYsNEW
         KLYSdT30HnfZeGwA+k6XtO69qOO8AHSNtrvkSF0U8tCzk+LeCRQLnVVUOcFHttNZj5iG
         ItTQ==
X-Forwarded-Encrypted: i=1; AL+hErFxOM5DBdUkZk6EqVhSk8XvKq3mUP5xpmbXgpfXzmQ6UKSEJSqYSqO6/LwriyKtsMCFfgUCcQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEgx4FZeb4byGR4yMj+SaYQ2Ik+UGxMR88CE+jygkuEPfFo7bDr
	GOFK9QlJCB4QJwG4n5xmo/FJJxDI4lfMB5MydTZ2G0Z0VZfdNB3BzWYxr9rwllmcTnE=
X-Gm-Gg: AZFdTZfvwCMUwjQ4gip5WJwtcf0utN8p0p96Fueu+iY6jDd0H7XbbtN359yyQRehCXV
	V1P2w6AwVnnykiiYpBkp0KtHq1dGY5AKX0er3Rj9BXA0VR++2ML6yKsuiyNoFz0gPcgUDfSFNso
	n3MZdHjLbyS6iehgGIWH2DY64kBvK8K+3Y06jFoDBlJ5D6+oUWAMxONAbYj9pl7QDeB0ysbVA5m
	K0O6CA7z0I94U7cEWdvOz4MbqTOMXRAgqkTdmDPUql1hGmLRzIJYuVEbXD0zJrkPi5ZOjPk/hx/
	hOXQxBeQJJRcsU9F60fJdSm/FcrO7ks8DhAMWexrhSYjNFP+xMDbfEyweOKPJ60HF6Xs1ILlcbF
	wyZLoFwskIkWInkA4gWblyZBsByy+J4VIupvLtJXxWlR36tblW5VAOK+Uogcq5/UsAJEYGAbWJL
	ZI5bQd7oEyRdkHBpEma3BpzMJPF4a4bytjH3OBntzZnOfXelIoXGR+55aUJldZ5apt7pGijaVVa
	l69eSw2GA5NWra+BpBFmurBDmuK7/FfPvhJdG97GbGhgbpbsB0VBIKEYC7F3aAYsA5cH6qaHyjW
	q5NZhitfuiDnEub2p5jZhWBo6k9iyrBD61RYWYB+8jyiz9VRzkXAwZH9vLxLHy92FOnpSiWRNpS
	r2XGwRu98Ln1BrL0ze2A=
X-Received: by 2002:a05:6402:3716:b0:6c7:30df:f58 with SMTP id 4fb4d7f45d1cf-6c7624021cfmr496592a12.7.1797265460310;
        Mon, 14 Dec 2026 08:24:20 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331dcsm2349255a12.18.2026.12.14.08.24.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:24:19 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 17:24:18 +0100
Message-Id: <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Luca Weiss" <luca.weiss@fairphone.com>,
 =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>, "Dmitry
 Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel (AMD)"
 <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
In-Reply-To: <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>

On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>
>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU=
,
>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>>
>> Hi Dmitry,
>>
>> sorry to barge in but I just wanted to let you know that I=C2=A0
>> gave this series a try on the Motorola Moto X 2014 (victara,
>> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
>> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
>> GENPD_FLAG_NO_STAY_ON".
>>
>> Display (command mode panel) works through the MDP IOMMU. The GPU
>> works too: the Sailfish OS compositor renders on freedreno (Mesa
>> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
>> on FP2. I tried 3D acceleration, and it works without issues.
>
> Could you please share your kernel branch, .config and kernel cmdline?
>
> Even trying on exactly v7.3-rc7 with the changes I hit the same issue
>
> [   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_f=
w [msm]] loaded qcom/a330_pm4.fw from new location
> [   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_f=
w [msm]] loaded qcom/a330_pfp.fw from new location
> [   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting =
to drain ringbuffer 0 rptr/wptr =3D 20/12
> (and then many many kernel errors on screen, but USB is already dead
> apparently)
>
> I'm essentially on a branch with these commits:
>
>
> * ARM: dts: qcom: msm8974: add MDSS reset
> * clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON
>
> * dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
> * iommu: arm-smmu: add global register definitions used by the QSMMU
> * iommu: qcom_iommu: extract context bank programming into a helper
> * iommu: qcom_iommu: support the short-descriptor pagetable format
> * iommu: qcom_iommu: handle the SMMU global register space
> * iommu: qcom_iommu: support non-TZ-managed instances
> * iommu: qcom_iommu: restore context bank state after power collapse
> * iommu: qcom_iommu: halt the micro-MMU while programming context banks
> * iommu: qcom_iommu: allow faulting transactions to terminate
> * iommu: qcom_iommu: program BFP (prefetch) settings
> * iommu: qcom_iommu: add the MSM8974 instances
> * ARM: dts: qcom: msm8974: add the IOMMUs
>
> Kernel cmdline being "cma=3D256m console=3Dtty0"
>
> @Dmitry: I still need to try your suggestion... didn't have much time
> for this platform lately :(

Quick self-update: tried with this diff that I made a while ago and it
works much much better! When starting up kmscube there's still a hang
but after it works.

[   73.036926] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pm4.fw from new location
[   73.039219] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pfp.fw from new location
[   76.074606] msm_mdp fd900100.display-controller: [drm:hangcheck_handler =
[msm]] *ERROR* 03030002: hangcheck detected gpu lockup rb 0!
[   76.075349] msm_mdp fd900100.display-controller: [drm:hangcheck_handler =
[msm]] *ERROR* 03030002:     completed fence: 4294967041
[   76.075909] msm_mdp fd900100.display-controller: [drm:hangcheck_handler =
[msm]] *ERROR* 03030002:     submitted fence: 4294967042
[   76.076523] msm_mdp fd900100.display-controller: [drm:recover_worker [ms=
m]] *ERROR* 03030002: hangcheck recover!
[   76.077620] msm_mdp fd900100.display-controller: [drm:recover_worker [ms=
m]] *ERROR* 03030002: offending task: kmscube (kmscube)
[   76.080391] revision: 330 (03030002)
[   76.080516] rb 0: fence:    -254/-254
[   76.080630] rptr:     32
[   76.080722] rb wptr:  32
[   76.080811] CP_SCRATCH_REG0: 0
[   76.080908] CP_SCRATCH_REG1: 0
[   76.081005] CP_SCRATCH_REG2: 4294967041
[   76.081108] CP_SCRATCH_REG3: 0
[   76.081198] CP_SCRATCH_REG4: 0
[   76.081291] CP_SCRATCH_REG5: 0
[   76.081381] CP_SCRATCH_REG6: 0
[   76.081469] CP_SCRATCH_REG7: 0
[   77.074557] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting to=
 drain ringbuffer 0 rptr/wptr =3D 0/20


Rendered 0 frames in 2.910409 sec (0.000000 fps)
Rendered 113 frames in 2.000039 sec (56.498899 fps)
Rendered 227 frames in 4.000177 sec (56.747482 fps)
Rendered 341 frames in 6.000311 sec (56.830383 fps)
Rendered 455 frames in 8.000458 sec (56.871746 fps)
Rendered 569 frames in 10.000594 sec (56.896619 fps)

This behavior actually reminds me a lot of the IOMMU branch I had
somewhat working some years ago, every time kmscube starts, there's a
hang but after it works solid.

Regards
Luca

Diff I currently have - will try tomorrow or so to figure out which part
is the good part.

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974pro-fairphone-fp2.dts b/arc=
h/arm/boot/dts/qcom/qcom-msm8974pro-fairphone-fp2.dts
index 34c60437551a..130c35990972 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974pro-fairphone-fp2.dts
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974pro-fairphone-fp2.dts
@@ -84,6 +84,11 @@ vreg_vph_pwr: vreg-vph-pwr {
=20
 		regulator-always-on;
 	};
+
+	foo {
+		compatible =3D "foobar";
+		power-domains =3D <&rpmpd MSM8974_VDDGFX>;
+	};
 };
=20
 &blsp1_i2c2 {
diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm897=
4.c
index b04885864baf..1a902230d138 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2400,6 +2400,7 @@ static struct gdsc oxili_gdsc =3D {
 		.name =3D "oxili",
 	},
 	.pwrsts =3D PWRSTS_OFF_ON,
+	.flags =3D ALWAYS_ON,
 };
=20
 static struct gdsc oxilicx_gdsc =3D {
@@ -2409,6 +2410,7 @@ static struct gdsc oxilicx_gdsc =3D {
 	},
 	.parent =3D &oxili_gdsc.pd,
 	.pwrsts =3D PWRSTS_OFF_ON,
+	.flags =3D ALWAYS_ON,
 };
=20
 static struct gdsc oxili_cx_gdsc_msm8226 =3D {


>
> Regards
> Luca
>
>>
>> Hope that helps!
>>
>> Thanks,
>> Micha=C5=82


