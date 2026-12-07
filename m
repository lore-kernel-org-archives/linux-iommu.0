Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626687;
	b=Y5MyyGvhkhu35wkR91tL54VYMLIUl0W7KpQmjqHv04x2Rl8vgzi13Tvsej2mQlcfxblP
	 KIEefbL8xjVj7od96NhKy3J2jb+MMjuVa0XCy4Cc7fqHp/GL69c7mJTC2eYLDbfarmkz8
	 a+/D/uVaHjkhBMvz4lgCzOajgvJmZdIjbgJWD4d68F94tb9wVhOb30xNuoqSuohejr6Cd
	 Rc75syQlzoCRO7CjKiW9Ev5T+UIDZu3JRAHHoLgwVbNc3zFynWV8bgoW6iB3520jsmC/p
	 W1bc8xgapeMI1res8y7Yt7bGZeInoIwFMpdiH/eUF3SHEG/1r+bR1OedJjY6W6YIMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626687;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=T4X/dnLhcyzhXYRVeKUV/vSezc71VlfUYf4qbSqylw4=;
	b=Y5HJWHcxETXlFjVHqiLkxTZjdCKAy0QXd0oT1P0D6StW18qO2ykPaGZEOqZ7448ZObNh
	 UkU5b4jaLqcmdtBl6d6dsmVkXlUxdFexaoAny91SBmn92D+pHxEQzD19LfS5vLCz/QKbx
	 T2lpCec1mQNx43l7QQcWdSGhSu0cywlFc8TQODYL5q77jTJ28d6idbKoyNwPVFzGQZqej
	 eC/6Lw8uhw0rQmBMNlYOwMt1cVXUBEM6zfovylpf9wbLIlg/htu50gJG2zFfsevttChG9
	 BA3mq77zSDmHSYRf6T/FqQXt8i9w7e1lL2YaZ2L2ggJtDUaWwMXx7G45f0TeUQKWQyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ey4+pN4p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA311606A31D;
	Mon,  7 Dec 2026 06:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ey4+pN4p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4CC11F0093B;
	Mon,  7 Dec 2026 06:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626687;
	bh=T4X/dnLhcyzhXYRVeKUV/vSezc71VlfUYf4qbSqylw4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Ey4+pN4pWiP/VNcsJQCxiDMV1fTDHfv4gatZTCkhxeO/bNZfwPPcWOjUXcremKi7v
	 k+hd4d1wUUxa3mjbDJO5F/gf720tFa9vtE16Qmlw4WJF2jMFU/DIsppGX/tWbyaYGy
	 0zUp9YkQ2390vxVuFRpJAxho8XTqINbXFJEFEYJ01BEfbJG0NGcvcaIzfLGjgGcsxV
	 uEpxugvKAv3Usz92OkUtOre7Q8kBP246Y4y/ZlHfEMZ3NNAONDhEsb8wU3wbDV3No1
	 vLV6jjYGIlAUVcx8XLkJZ1Xb774Ow/Z3e8+ayp3S9wg+UcayOeUVWBIMix+78NZX8J
	 da6LFZoJPNwFg==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Leon Romanovsky <leon@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH 10/17] driver core: Expose device trust authorization
 through sysfs
In-Reply-To: <20261105-device-trust-core-v1-10-1e536825b4eb@nvidia.com>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-10-1e536825b4eb@nvidia.com>
Date: Mon, 07 Dec 2026 12:27:52 +0530
Message-ID: <yq5a33s9pogf.fsf@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Leon Romanovsky <leon@kernel.org> writes:

> From: Leon Romanovsky <leonro@nvidia.com>

 [ ... 249 lines skipped ... ] 

> +static ssize_t trust_policy_store(struct device *dev,
> +				  const struct device_attribute *attr,
> +				  const char *buf, size_t count)
> +{
> +	int policy, ret;
> +
> +	policy = sysfs_match_string(device_trust_policy_names, buf);
> +	if (policy < 0)
> +		return policy;
> +
> +	ret = device_trust_set_policy(dev, policy);
> +
> +	return ret ? ret : count;
> +}
> +static DEVICE_ATTR_RW(trust_policy);
> +

Should we have a bus-level callback here? For example, for a PCI device
in a confidential-computing guest, the callback could reject a
transition to the fully trusted state unless the device has been
accepted through TDISP and is in the TDISP_RUN state.

-aneesh
