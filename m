Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832454;
	b=A7ueBK7AWyCJKwz+wUwv8eLUDbFbKhQCdGAdgPhkpymJaWzM5+qT9d5d3BMmauJHJj2F
	 Hi9tXlEM9cZ73hNNxFhZy5FFjSSvrR2fqsoz5mM3O5u0HG+VszRyYhoz11ihSnDOv6//N
	 RpOhK5+SOgANfRqVGIA2gl6gn3CpyHla6hC9ae4OJhE6pUFYE2M+PY72diW+lWROsq9xt
	 ZsQvTkH8P9sYUNK2e0mHVej26tJXCiwCnrXF4hCfHMS0H7EYvZfh5qXjmwWbACEwwmSDG
	 jSb7sSeZWnFlZt6Fa5y7zviEQyg+Tov4I6c7RZ8hXjcJRG9QgMfZXqCcEdrOMosRMGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2YF7int+vO5GVCGutYmK6iirSV2uCpbVKpY7kaAZXNc=;
	b=CZBMSq+uPNspHn27hHZscVNiAQEKSg983S6FUlCyp5IYA5dHjj2kbbY1kqYtUKXaZUsD
	 gQuRgsQgIuBn2MGTf1elJSCkGhzmJS2mb12m/66fOuX/J9+B7Welm4AHNIYJsZ6RoQZIs
	 N45knkPfK0GjfmDSwFw/sEwHhigHVmC6Vd/k3l7SPNW9WrZsZW30Nbm8M8csFqvVLQu1d
	 YhkU+Tsp+1nGbfBFpB0sEFZ5m+Y9yENgyNYO3p8SdL443EemdjuPLqQ7hBSyengMeKX71
	 W3+PwzxQoql6Xna5aTjBGCERcZyY2vA9aFSBjDnvQFKs13rwplOFxQVQlqsc5HhX/pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=bstb0bR3;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA4C606A687
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 16:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA4C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=bstb0bR3
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-930c0f9c1b1so138058185a.1
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 08:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796832453; x=1797437253; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2YF7int+vO5GVCGutYmK6iirSV2uCpbVKpY7kaAZXNc=;
        b=bstb0bR3zIUY7qBYaFpUHPDyaK6AX9ldVDlJXzq60bfbGoMgF2Yw4clc9P/ZogrKrR
         aWa6S7Uh2hFe6sqoNXGzJOOX65VO0MuRsNWXvuGd0pX0mW6vKCb0iExpumFsLbbxbDNM
         akFZwO5UaFHim1ijsMhCbydmzeAgvVcvRzNZSzA1msZJNA9XO6SYENo4A48pmgATzwCa
         JnC1MalQT720oSSlrXzp5dqgGytPuVnVClj10wPkyfhVVYk0R+V/b3VZN1U9ct9Ab4/V
         byk6JUHQtSqPQCvaxVEJPe+Fxxouh+zdey2qJ/+LHh9g/ZjcEMXVnBy6M/cpSwK9LQRl
         Jd4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832453; x=1797437253;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2YF7int+vO5GVCGutYmK6iirSV2uCpbVKpY7kaAZXNc=;
        b=hES2dxD1EjbaII5W5Ln5X6mv0Zwl42u5/WhHDOKNHLDlm0yAeT6nUN+c/sHIMfZtKh
         rGgeL9WfgaXDiMBTS1Stb+T9Z68ASlp7HLpUtoMWyTmDoekwfn51UuaBV1xIcvi7oGQD
         mBoOXaFEejKuzwGDKx+WBtodWS/biLh8kbo9S4oDSzNrLi8i9vC1HR294QDYtLgrrYz9
         Ims9XTTVvB3/JivOdZXHmsem71GBw35QM6GmGqwTDTpCducJQDS/NcljH2DzudJNAIA2
         cnE8ZK73fCu+d5op4uG1SjmHqqJDWeFzLolgbCGWvv+c0u7czwmPgNqdvn3uVRpa/k7y
         ZeaQ==
X-Forwarded-Encrypted: i=1; AL+hErHBN6Qhd6un5Y/AZ5oraYCzUF5H9+aToP94cHM/OqCMqGWZD0y6B+eWTxAcGkuTYqkU18AOOg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/hgYz//Blf9IrEefpB0bQuFTbsWSCTZU5+NyzHq9qADJhjnzDW
	R3Ph56LGcW2C544ROYPQticRaJh5DW0ZCqAc+EXdnKjHMHbNhBYubx7k4nIcJgjVpmA=
X-Gm-Gg: AZFdTZcNwSLKZWDcAdjKm3oAeybGsX/Z4Cqy0i6D6geuToL0KwIiMNlLRHSL2RYycGk
	mYMH339BiM/WfbqErZibH2JzCbpe+Gsp3XLL6Py/KcIEVRFMS8b0IqunzGJP1wqXwJcIUTdcjYL
	FSUqNcSR+FKRW/6szwvKRxtlpuYfz/OFkfzl8pAr0u8AGvD7/MBd1ameTlh2EZ+G/vRBuD1r4om
	UDwRUvJfbdvwQHsBebA7XJeZS0I0asJJeXOcfFqLueKUXXosBETHhnmBnXkAgA5Wi8vkntIk9ox
	xKy12D+mDbqnfJ5y1ujR+Wa7TPYHWmteBMSoh3h8XLewyxcQ5sG1K2ImREH1+jGZ+65FIvefsf3
	K+7HSBGwhfS3dhL9SofYeXBukEcmcrrPAsQnuHc9QJfSk8IyZpQkyTtVRAZwQyeLIc63cXm2IcN
	jV3XHgOcD/YWkiSo3kC2fyK3/4IRmDIfRa38CDoLaxXVqPdJL9e1g8JvskI4dnLBUJR6X+I0Su8
	JvaK5R5Y/eFh61D6VCoCB9VEEZ/8jD1DCY3eB+9Ybti1bVOH8z3YfytrQk8NKNFW6f3dCaTH1Wl
	I5qnNljuKwAwFRd9MvdDbMJkdKpfd/p8/afcPMM4SZBEvYm7/Ygmk9SlLzNCTltUr3Ly6vZ5cD5
	2J7GbUEyy
X-Received: by 2002:a05:620a:439e:b0:948:e2fb:8ffd with SMTP id af79cd13be357-94ac2eb6d20mr555568085a.75.1796832451627;
        Wed, 09 Dec 2026 08:07:31 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43fcfd3sm209107085a.10.2026.12.09.08.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:07:31 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbKCY-00000007Go1-1YjS;
	Wed, 09 Dec 2026 12:07:30 -0400
Date: Wed, 9 Dec 2026 12:07:30 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Qihang <q.h.hack.winter@gmail.com>
Cc: Nicolin Chen <nicolinc@nvidia.com>, Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	Baolu Lu <baolu.lu@linux.intel.com>, iommu@lists.linux.dev
Subject: Re: [PATCH] iommufd: Validate hw_queue dependency against concurrent
 destroy
Message-ID: <20261209160730.GH1074888@ziepe.ca>
References: <179559231210.4471.14931493215349444982@gmail.com>
 <axhOFX2YDUjcNZdi@nvidia.com>
 <179683125462.72613.13841513217117458746@gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179683125462.72613.13841513217117458746@gmail.com>

On Wed, Dec 09, 2026 at 11:47:34PM +0800, Qihang wrote:
> Right. Jason's applied commit 114ea395d96b already returns -ENOENT, but
> the kerneldoc in include/linux/iommufd.h and the commit message still say
> -EBUSY: the two -EBUSY mentions in the log and
> 
> - * published or has already been removed yields -EBUSY. Call
> + * published or has already been removed yields -ENOENT. Call
> 
> Jason, could you fold these while the commit is still in for-next?

Oops, I deleted the comment. Generally we don't exhuastively document
errnos unless there is special behaviors the guest is supposed to do.

Jason
