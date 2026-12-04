Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796372997;
	b=M66ZOjoQwqjC6fJPoCBL0jkNOK5+WOE9mc6INE9bWVHZ5ea390Y/xELWuGdJ4uz57Zo+
	 DbQVnT2Q7sYZVe36n9B3VZ1sT6qxA8zmhcfLVSZWYN/M5KOLzAVe5Lo4E7r9YfKzNDEfb
	 pGG99NX7UvyxXnMIYDUqcf4yUskLkoOu3MxEkKGv9o84lUAX6NUDktbk9MEUi0nxxpRpb
	 YEE89nHnVqKptV4onv6e7OZ26+qiDIsZmEr8abu7+UaYWm7BZsKAexijQnHbxP6MRIk27
	 cbwzsYjEhx0TLqrgB94ELnJpobdYs2XqpiNQhgVvzlN66Rvw3BbACoB1KXsXOl41tuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
	b=L2VtkqqxvzF07Cnsw5i95/o6ZQ0oy1T2nKXqfoyVKfuokOHChBZeQ/GVeSuLSv2OZPzR
	 41eHfW1wYzSO65Y3Xgtkj76KenGCzqseiccnyJRObmnXTGyXq8CVAXCrJXFTPk2ncOsxY
	 FEp5V2BCiGpjhA93N7gNUlQVPuSaapmnySUOzmCGToYKmDOOfVRRD6CPzd68kyHQT31+c
	 9Aj119/klnPx+Te8+PnVzCOXphMfiq4FOxq6YROPy3p8y11/OlL+Z64vBWP7opGXCJjB9
	 nBf/nvX037KBQUNBxBX2HXe74QtruB7AVCEOPIXpbH2nVOuZHLA8DTdcF25pIz760vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="RJB/Erd2";
	arc=fail smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD77606A32D
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 08:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD77606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RJB/Erd2
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e47347279so434030f8f.1
        for <iommu@lists.linux.dev>; Fri, 04 Dec 2026 00:29:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796372996; cv=none;
        d=google.com; s=arc-20260327;
        b=e9BF/RhfgMCZ158YriZf9+E1NDP8/K/olqhr+h9k1VGWziK6IB+Aem5ZDdPRsnX+YC
         1jhzNDb9hgmRxdN8VK+OIMG7oPzQCOoMUL6Ke6cD5LQNF1oQDj8UF4KhIClTjeYT/D5h
         gVxmZf5pTORoBe0HPwvzA9lB7lQHSGvG3aWJHrO37iHrHIMK1LbGz3mlMEQnMlk7ndvI
         szHtbR4ELyXsrO5Qm7hZItknr7P6RyoIfL9K8i2rjRv+BQyEYoKERvoVPH/9mxkIDwc/
         yZfAcbAXloJK7+ZcmYePvqiEuVtz6IS+Cj7z/eea87KnsAEL3m6YckGnc6a+OAiYruge
         9YsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
        fh=hAYUMgFu3jyT9/h9reNbOY0i8pknM9YACJwSt9I0dOU=;
        b=ACdd8hZgVK0WwhDL5ECbJaUTlIuNLP0Ja4STyCbxN+DIMjMwNSAZtzTHXUVWNdYwfG
         /T98O17I+7DuqR+/OLuwCqQ8n5k1Fb9VRZzYy48HR3Obj+n1nofTYUH+/jAdTfBCOe7+
         b8ShhktYRPSTezQXUVXnk23V0q5oxiiDNDrKvknMGpyefIJ1wd42TeM4IOPjn30vqlTu
         isdpPEp/Ay62JmSj83OURic1TBoHHYN/lWTvy/qCGGYYquz+ka8kdnHdfsf3ja05RIda
         QJfCEQSFqhW/0kZQ6wRgpyqoUcXe9TM7zXc7+d3kR8LqMbYclY+KGPnZB0wfPgT0aTaT
         PBjw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796372996; x=1796977796; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
        b=RJB/Erd2ZpuoS4fpzpDC7JQIBAfOw10I+Z/bkRuOQ12De5IAFPu//NDggK0iiKBfGu
         qfSPt1iO1xlcyMKZ9cij3ADECNDHntr3IXEHL5D6wS3Y7ZllJ8eVrsC6Jf8giNgNx7vL
         stjnG9SiZO5GkeoGjfHtC3Z9xtPPt/biRhtmblSCGRkEZxwRFraqV4rJRA6+vwnXjK1L
         AM+9mOJdZTTQ1Vr6ra5TcBYMx8mFhFdplpYQ9bjlfPiAHU9zCTxEHW9Iy98MHrYa7e9D
         Gav6qT9pENoc5MyvgqYpwmL7uB8UW3ic7bFki9JAyPXDe18tScSaPGC3Gstlg/cbN7q7
         pYqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372996; x=1796977796;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
        b=yu7sA/nIpD3WF1yYmzZqWpp7S/A1qF6MOrqYkqEvicI4DE4MqoFsVsBl4+uw5eIkS4
         aLLyFckoJ9oBrdDJS2Zyi4HyE3Q9XByadRHkytcjTif4AtO5HVd9og9mF5BlMCcQT8E4
         sOLC6Lxw32qhFa4nnjHi3zo1t1v1OHfJo7GNgZzIrAU8Trtu0VFhs8B0YEzrGNXHRSDg
         bQ+VtLH1ykp8BFowThYiiA1cpsXOtnqXH3VNZDQRey+rwYxhWpmpqfYgj182YDx7wDde
         UbMU6xbkY44cfME8Z0XCCz4W6cBe5tx6nFW0ui2jcZEw1PsU2yzp+7xOPPXv/gFP+tI5
         C+Ew==
X-Forwarded-Encrypted: i=1; AL+hErFrw40O7vKFz1is2YJBf/kY1KmV0ADblt5EOBacBnfIdpUh3kn6WhHiCsRINRZByKlpQadiLg==@lists.linux.dev
X-Gm-Message-State: APuU4Z92wyBsepB7WnOfXTgoC1RNC4zNhKG6ZVaw22T0PzIsr368uJsg
	o97Ru2vaCXoWesOYXLU3FPWvterrO3ykQ6BlQgyy0bESHYWL4MT73cAi++7beQfGZZYY+yKho9u
	Dw6WwsQVA1cfDG+6g6xvq+sJFBnk79fO80TLAGuPf
X-Gm-Gg: AZFdTZf8DJs1YIgMWX8qYAhelBboqD+1S4DlVCQeLZ8aFQKwySeayMaDUHSfVjDa2C5
	usL1i3Yg6hBdMTfO0Redsmq5KpwhdNpygmzHSaLztN9Op0B1D29K+XQpmjyo02mPbTWgbs2BLap
	d66vWXGwLkHZsq/jNo2DpWUCVk93CuykHgMWebYjO6q73UuoENMENiIpFeCWk1Ej6DzUf/Oaugw
	V5D6TvJkgtFwbWeP+EpmghVvVB8uEHetz8nUk7qo3j6xtF6zrMV2XT1iDPOfTh9DGV3WAbv2yVw
	loysPaxiNUzwIxX2Yk7mZHWfNEgU3P4oY3UImwoRiL48vCiaJ//VRkuWw37DzUnb7oXLNpvNl5A
	PVmrX+sNp78aui5UQ0J6Xa6hUCihVKuP0QxXvxEEaUesO6wmnxli9B1N7oDfgnR94m8qul6Rlzl
	PyrOtNHRp+WLnjhlT4jI1wm1SU75ftt3GLcAtWH7ggKy7f
X-Received: by 2002:a05:6000:460c:b0:48e:7470:9e98 with SMTP id
 ffacd0b85a97d-4d1e9b1fabamr2357141f8f.39.1796372995193; Fri, 04 Dec 2026
 00:29:55 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
 <20261117-tyr-remap-2mb-v1-2-2a8efd4c8180@google.com> <CAH5fLgjwOypVwBGaac100KiyCCwb+SqQU6Fz=CO98tJCd3zG4w@mail.gmail.com>
 <axJqZlh1WdkVO-Ua@8bytes.org>
In-Reply-To: <axJqZlh1WdkVO-Ua@8bytes.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 4 Dec 2026 09:29:41 +0100
X-Gm-Features: Aa3M54peI9wz7WQ8SL-_S4Tz5QzJBBkA5i_3cwcoU-WN5C4BZzWt2kJbV5_s2oc
Message-ID: <CAH5fLghurmUZSi85PKg8Jf3x+yjcMX+tiumrmxbm6tA3VYYRbw@mail.gmail.com>
Subject: Re: [PATCH 2/4] rust: iommu: pgtable: add iova_to_phys
To: Joerg Roedel <joro@8bytes.org>
Cc: Will Deacon <will@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Matthew Brost <matthew.brost@intel.com>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Robin Murphy <robin.murphy@arm.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev, 
	Deborah Brouwer <deborah.brouwer@collabora.com>, Sami Tolvanen <samitolvanen@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:23=E2=80=AFAM Joerg Roedel <joro@8bytes.org> wrote=
:
>
> Hi Alice,
>
> On Thu, Nov 19, 2026 at 05:23:22PM +0100, Alice Ryhl wrote:
> > Joerg, Will, any objections to merging this through drm-rust-next?
>
> No objections.
>
> Acked-by: Joerg Roedel <joerg.roedel@amd.com>

Thanks!
