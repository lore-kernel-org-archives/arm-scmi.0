Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632148;
	b=x+OabExWsCN+0Q+YU/riR6ECJ2FRW1ouesQz9owZMSKNwSh+YkwTK37j3JITqJSQdBHi
	 VyOLcX9AQhrOxOyVrcU4Nj0J7GSlkN6f8u4NMaJA7eoW3yUBl6oSco5LPSgYzH0mDIquQ
	 sQIuN4KNZWIP0T23HZnpnhA0Sgl9CxfVH0YZPavD2/63utv+2BXRSdxE/23jw5P3AwvN0
	 UUkk84vY0VKws7rEJPvnDnYpRKVmQcht4N5GnsVN0XzSkdhJ22zvQzIZxa1Ty2yOT8jR+
	 NvWCKpvDB6IzIDCaVHTacm4qd0648MfPZrn0j9xtQ7qluO4IOq3RFljstzLBAWLGb8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632148;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=GbMwYjv4p2B+E2UEEY9BB0C/p9xwrdFM7lj+C83prkE=;
	b=cNiywfaDYGJPeGnYyeCUiL/qd85Fo40sjr4a/DLDhcEvGsYvYzvWqF5dk0Oi93kozAUY
	 RLqMqjTxMwYwVfnICYljUaDmATTaYdp6afEA2Y0ZyWlP9njrfety9/ja8QUoY49F7cqLL
	 kQUIwZJn/FInJ1hDc0GG6TiBycXGGPXWQq0CRtmmpkuE/KOBmUl+oxRniBInF+xEGaD8P
	 zrBQiDREJpTbPn172FrF4JQ55rZrCLUMaH0DrGRwnaSp8FDA+P6I96o4TsBlmqgoYyPnc
	 M6xWxM4J37gXZoLhJyaKSCcSuivUIAWbgw3/09TE1JSGwHXkmxR6aLpAib/bNrEjYGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="GqzH/U6k";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C7C9606A322;
	Mon,  7 Dec 2026 08:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GqzH/U6k
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A590B1476;
	Mon,  7 Dec 2026 00:28:58 -0800 (PST)
Received: from e121740.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 43AAF3F7B4;
	Mon,  7 Dec 2026 00:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796632141; bh=UjA2ETKcbu2JJW91hPNyeNqjrw+2BlkNIZnx7p5q8uc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=GqzH/U6klIQpj6G7ua4fpI87NhuDW+MmKfr7vdFx27xKtStID8D9RGbAsY6Rkw1gh
	 kwZLozlbcU4g1wlLKr7x9QUzDtp8Pw+t+RbHFP+/hFmUZNnhV27A52iVwdJPsn19RU
	 GsWw1bSwPUTT/HaZRYw+qQCEoAwK/U7wmXuKM4Lk=
Date: Mon, 7 Dec 2026 08:28:51 +0000
From: Philip Radford <philip.radford@arm.com>
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org, sudeep.holla@arm.com,
	cristian.marussi@arm.com
Subject: Re: [PATCH v1 0/1] powercap: arm_scmi: Keep protocol ops private to
 each zone
Message-ID: <axZuQzMfDvPT4oPk@e121740.arm.com>
References: <20261202083635.619055-1-philip.radford@arm.com>
 <axYOKgGmYmx9D2wv@shlinux89>
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axYOKgGmYmx9D2wv@shlinux89>

On Mon, Dec 07, 2026 at 09:38:50AM +0800, Peng Fan wrote:
> On Wed, Dec 02, 2026 at 08:36:34AM +0000, Philip Radford wrote:
> >Hi,
> >

Hi, 

Thanks for the review.

> >This patch addresses an SCMI bug reported by Sashiko. Global powercap ops
> >were at risk of being overwritten with an ERR_PTR value if a subsequent
> >zone failed during scmi_powercap_probe() in a multi-instance system.
> >
> >This patch stores the pointer in each registered zone to avoid this issue.
> >
> >Based on v7.4-rc3 and tested on a multi-instance scenario on an emulated
> >setup.
> 
> scmi_pm_domain.c and clk-scmi.c also use global pointer.
> 
> Do you plan to address them?
> 
> Regards
> Peng
> 

This patch is only for this one issue, however I'll raise the other
instances of it in pm and clk so they can be prioritised accordingly.

Regards,
Phil
