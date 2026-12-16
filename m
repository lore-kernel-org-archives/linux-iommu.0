Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419387;
	b=S564PznnD71deDvuZpgiucWy8vKur4kRbVOEZHOFi6Egs0UjWwj7c0z7h0f9awX04l4t
	 4vGlcFfm2OfSEH0238R3pB8q9YhuQM0T1G/U5aI/4F6yj6lOaUwIOE46sUyUhfCYRwro4
	 gjEWYnVMcJcS6X28E9KNFQOSIPwdjBkPV5MKlJq6KgF6zd5JkjQtbxC+DE+STcK1ffAu5
	 hstVdHen7rromprAXkUAiZb4OkPAooJdEisJd83kfZP/2I7ZoWdEwbe9M9CK/YxpNRwqD
	 jIjcNJOajdHQSrfGTPvbdmyXhitdKtj9AiinCnsPHMKQqBWaYxNh0QrwCDY4V5RFk1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=+Zt8dcbplEGesO6Q17NaBhcGJh6kMaYEaEcUYJVUHqc=;
	b=1IKWl6bZ7yFUGvffQzASF7h4pr3/LO3uiyxPObnP0VQJDR88iPZ/+jnww2nEr/e9e9Nj
	 AgV21WFzGh2d7/atyLuNrJFN1E/31dxcLUL7lW9S3TJUt7YPR0MGzn/EjCAYfqUCgn/bA
	 UrvHtP4JBL4qtNcTJoRFMh7v2jJKuNhGpoLbSsQ9tSSTmsE+Z5GfcGvSZFt9s0DGhEPDa
	 pfbMZRgyv6IP4Q4EkvYAn5SlHNem9ezRUa272H993S26SY2LoDYZU5gf9IqzTbXWM1FQ2
	 AGA3QKFKlFj67WzRRRLocTXn0pMw8aoMzCVGIL3YD82Ss8TAv+D3jsiRx824wYxJzBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ZaVZJtPL;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EFF606A324
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EFF606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ZaVZJtPL
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5588e01920so383504066b.0
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 03:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797419385; x=1798024185; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+Zt8dcbplEGesO6Q17NaBhcGJh6kMaYEaEcUYJVUHqc=;
        b=ZaVZJtPLQeCoJSQ4UD5FBChTa9mpsXYEw/i05SEePw/8qjhYa7iUvNT2pFG1r3CbLg
         kX7uq6GbtmQVsUORguw36z57e7qZY26yRanzEVDJihU1IVP1SrXifVLATOhlkAdMTQ5F
         MM2cKJjLnFkochhk3rcyrOozj/ao8ym2EbnsFbmxlN9YqdL3Zt1Kq9PQoys52MZ3eF9u
         AItU/uL7yEuHq94R01zYY9ggq3bp38dKrXN18etfASwnCfS6oxmJ+8AILc1Dk/s21iAD
         JMDicr4UtrdluAaRiTslFF70MXbpM/Yp097u6N5XRwB5HHyp3iQE9fldBcoL6l/iisTc
         ShJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419385; x=1798024185;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Zt8dcbplEGesO6Q17NaBhcGJh6kMaYEaEcUYJVUHqc=;
        b=yeO/5hwYX1fSpPKirLv6tfSqWZHORhmrR/rOxJc0QxV6NZLOrEtqxcYZF+otxPlkDs
         kwr72v/vF0hNaBlP9A8tPyHjvPEHZ1bU++RRZ7ygSn1DgJUAGdgv2NLwtzqCRDoeiG8D
         QO/sE+WV6lOxEFqviK65MxpxN3p2ioEoFl9nRtEP+eiVJCwHViRY4j3Dh0FpppsX/D34
         KTUz1gKk2VeA/rvEIFbxcJoN7J4I0qem0qBQuaP32B7zBS2bCrCNezVOe8o68uB+zGKW
         gC4140yxb9xAIevajPOL9BqWhUoWOPkyuO8trG/xAexdOoQUpkgbZTUN4KHEZ+P/ikss
         zqww==
X-Forwarded-Encrypted: i=1; AL+hErFG1yRi/A6E2QHr84K/CLVHJ+Q/zymCJU+XrQ3t4R2SZ8P07aQ1d+Pmw4/DLGp5HpzpqsJKhw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHqKKFzDhLOqXRDFOtClFiGHkZZQDFoaU/isuc8dA39ov9skvAD
	le9Z7oElvU0TL5Sjq7VTNhIaAhlp3J4E7mYrwumCqTyGlLDb6kqlI8U2r1GZUfw9oiE=
X-Gm-Gg: AZFdTZcEyWpWCAPLGkGupGTzLUJus6/3oUGjY3hrh2gh8wUp1GLwAMfL/cnZc+cOM3x
	iqS+JUTfI8VCkFK+ugPjLCpoLoCCOFbJEuJB1q2j+8OuNFC5uliSBcZ4T4VvBM99G+2W7WgKXgO
	2cWwfrPPT1x24iS0lkx+Bi1Li4d17wKMuuJHE1k9Cv879MyRg5BdDu4qF9T7shui7nEzb40PG37
	vetnlqnCIU3UyfeJKUXZ2QrloA+XM5NtprOwQK/7LkNAlBGRznukT0Iw0eKQrhYx4VDDovNxHHw
	hB3UOk21Qhqv5BlGc3wTIyFo10wPBogvCBrLSkNvaj2ScHWPjHSItv/hF1t66K6DE8wGHDzPOuk
	zwnJfvlaw0fpL8g5Mox7MPzB0/OCDwTMTkjWJPM5zeupApKwkS/gA+nVWjU7ckycXV6ZKTlLehI
	nabBliixjAVQNGN4J6Wqh/PNii9Z1sc/E6uTrAt8WVZuIo35YC0f/pkm794l8IYqmE9kY10ozgE
	gPXQRfJ67BAn9ypUjXDKKrVBPabqSWj8+nriiugc7qKx3kilEj8vUfRG6AIkNuI3AuE+5lR/K8O
	s3NFixhtCj7r6EABON3jlKpMF2VnT2YkMllk6dKEHdlR+Jy7qVeO5pcuQoQ+ZrHIyBQr62AAjFn
	nPNxzyKU9Qap1elu5fKs=
X-Received: by 2002:a17:907:c715:b0:c51:34ae:dd7 with SMTP id a640c23a62f3a-c5674ea2305mr146750266b.17.1797419384858;
        Wed, 16 Dec 2026 03:09:44 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm68586366b.49.2026.12.16.03.09.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:09:44 -0800 (PST)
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
Date: Wed, 16 Dec 2026 12:09:43 +0100
Message-Id: <DNM3ZTR3HK9G.3SRKJ78R2HWI2@fairphone.com>
Cc: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>,
 =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>, "Joerg
 Roedel (AMD)" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com> <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com> <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com> <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com> <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com> <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
In-Reply-To: <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>

On Wed Dec 16, 2026 at 11:33 AM CET, Dmitry Baryshkov wrote:
> On Wed, Dec 16, 2026 at 10:33:37AM +0100, Luca Weiss wrote:
>> Hi Konrad,
>>=20
>> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
>> > On 12/16/26 10:03 AM, Luca Weiss wrote:
>> >> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>> >>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>> >>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>> >>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>> >>>>>
>> >>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by displa=
y, GPU,
>> >>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SM=
MU v1
>> >
>> > [...]
>> >
>> >
>> >>>> @Dmitry: I still need to try your suggestion... didn't have much ti=
me
>> >>>> for this platform lately :(
>> >>>
>> >>> Quick self-update: tried with this diff that I made a while ago and =
it
>> >>> works much much better! When starting up kmscube there's still a han=
g
>> >>> but after it works.
>> >>=20
>> >> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
=3D
>> >> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
>> >> that's the parent) is what's making it work (with that initial hang, =
but
>> >> still)!
>> >>=20
>> >> Dmitry, any clue what a proper fix would be?
>> >
>> > oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
>> > gdsc vote on that (also on a4xx, but not on a5xx onwards)
>>=20
>> gpu_iommu already has "power-domains =3D <&mmcc OXILICX_GDSC>;" in
>> Dmitry's patches, so it should already be on when required.
>>=20
>> And oxilicx has set the parent to oxili(gx), so that one should also be
>> on then.
>>=20
>> Then I'm thinking about gdsc flags but I don't see any reference in
>> downstream to any flag that should be different. I think I've seen
>> patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
>> sure...
>
> Could you please try the following patch? If it fixes an issue for you,
> I'll include it in v2.
>
> From 41b43ccdd678687cd10a773c1c929c002fb1744f Mon Sep 17 00:00:00 2001
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Date: Wed, 16 Dec 2026 06:37:05 +0200
> Subject: [PATCH] clk: qcom: mmcc-msm8974: power cycle the Oxili GX GDSC a=
t
>  probe
>
> On msm8974 the GPU never initialises: the first hw_init already times
> out waiting for the ringbuffer to drain ("rptr/wptr =3D F8/12") and fails
> with -EINVAL, while RBBM_HW_VERSION reads back fine. All later attempts
> fail the same way.
>
> The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
> off. The core does not run from that state; it needs GX to have been
> collapsed once. Downstream gets this as a side effect: KGSL drops both
> rails at the end of its one-time init, before the first real start.
> Upstream used to get it from genpd powering off unused domains at late
> init, but since that was deferred to ->sync_state(), genpd keeps GX on,
> and by then the GPU and its IOMMU already hold OXILICX, and thus GX, on.
>
> Collapse OXILICX and GX at probe, before the GDSCs are registered, so
> that the first GPU power-up starts from a power-collapsed GX. MSM8226
> has no GX GDSC and is left alone.

Yes, this really seems to work for me!!

No GDSC hack needed anymore, so GPU works at all, and there's no initial
GPU hang every time kmscube is started.

Also tried now to start Phosh UI and it works nicely :)

Regards
Luca

>
> Fixes: 13a4b7fb6260 ("pmdomain: core: Leave powered-on genpds on until la=
te_initcall_sync")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/mmcc-msm8974.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>
> diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8=
974.c
> index f2e802cf6afc..c6aa7da577d7 100644
> --- a/drivers/clk/qcom/mmcc-msm8974.c
> +++ b/drivers/clk/qcom/mmcc-msm8974.c
> @@ -2747,6 +2747,22 @@ static void msm8226_clock_override(void)
>  	cpp_clk_src.freq_tbl =3D ftbl_camss_vfe_cpp_clk_msm8226;
>  }
> =20
> +#define GDSC_PWR_ON		BIT(31)
> +#define GDSC_SW_COLLAPSE	BIT(0)
> +
> +static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap=
 *regmap,
> +				       struct gdsc *sc)
> +{
> +	u32 val;
> +	int ret;
> +
> +	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPS=
E);
> +	ret =3D regmap_read_poll_timeout(regmap, sc->gdscr, val,
> +				       !(val & GDSC_PWR_ON), 1, 2000);
> +	if (ret)
> +		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
> +}
> +
>  static int mmcc_msm8974_probe(struct platform_device *pdev)
>  {
>  	struct regmap *regmap;
> @@ -2763,6 +2779,10 @@ static int mmcc_msm8974_probe(struct platform_devi=
ce *pdev)
>  	if (desc =3D=3D &mmcc_msm8974_desc) {
>  		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
>  		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
> +
> +		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
> +		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc);
> +		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
>  	} else {
>  		msm8226_clock_override();
>  	}


