Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384355;
	b=ce8i0V9BKC3FBliWpev97yMN/W+KJLRLrR7NGEDCxR0taJ/QkUFX94/hfEcLVhyXYpc8
	 5D5jOFILj5EU7CuZBtiR983YiKAD8XSZbMIWOyVOXtJ0rc9SM08VyOW6pQAVuScXMyzjX
	 4s8qNuS+s3WPCkmnUlYy30KC2PmxVuwbV5yDpstwzC2hITPP36kHjVqMmLc0982Usd7nt
	 0JzGh1YbJYyOTyCMnb1NFcqCS5dCPp277evUgW+rXoE7oLhKbaL3Yqh4u5/nDlKgXtGSr
	 KcWikS6rb/ytrb/pr6YCsIAkQZJWbokPf4KSSEPZhL9mVrPvibLhvArfkhbEqXvnXGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384355;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=MsHjeFFW+WXlRs20bKe554Yw7qWEeQFptE4/wgLeUSk=;
	b=ygyhhVMktA7khzwgnhrEjjOQ9LaIHrC+N71FuaOAfymv4O0v7zcVPPUbdCPTgbFuaf/a
	 f00uwBvuRwGHyMZ0Qup9fNd5b9k6QwkdpH4iAgl+xmXTikuilv2dDIQFGWZDzOwpl91CQ
	 1FV862PDHbBTMdmet3YlqTzpwwed1u9CFqG6KyGFCQ2FkzK3y6TMFklrQ00q6EgXbxO+r
	 Veh0H+U2yBCJrUNtxjCDYxRRbCHpWpaf6a4SyZ/l7bfnA9CR4jdR7EREN4BBSgQdiUEAB
	 Orp8ZmfD5yBM5wqfN8rwmn14QmD+h5Xj84meCYko5h0JOH55cid3XGLdD+B9ktdfWxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="i/NJnFfU";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE0A5606A32C;
	Fri,  4 Dec 2026 11:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0A5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=i/NJnFfU
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 782D114BF;
	Fri,  4 Dec 2026 03:39:11 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 969533F632;
	Fri,  4 Dec 2026 03:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796384354; bh=DElwPcJKvxXXBxs7aWozu4uy1kQUyzC6opb75sLI2JU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=i/NJnFfURZgg0WTz0VZYldQvgN2nOYbDhyk19B0NCbOP4aQmYH3DLaLCmH9IeR4Mk
	 F/GvD3ueuFSVzQTTGBO6vUpCOYU0P6yl1MJRz79hscb9KZ+DA0dIzmeVwhyHBb4WSm
	 WIJQ8F1u8JNZXHw7Kr+GL7D4sxIEOf0u6vGr7SVs=
Date: Fri, 4 Dec 2026 11:39:09 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Philip Radford <philip.radford@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org, sudeep.holla@arm.com,
	cristian.marussi@arm.com
Subject: Re: [PATCH v1 0/1] firmware: arm_scmi: Lock powercap state updates
Message-ID: <axKmXaNYFeFEFmyS@pluto>
References: <20261204111428.1004885-1-philip.radford@arm.com>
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
In-Reply-To: <20261204111428.1004885-1-philip.radford@arm.com>

On Fri, Dec 04, 2026 at 11:14:27AM +0000, Philip Radford wrote:
> Hi,
> 

Hi,

a quick one Philip, no need usually to add a cover-letter for a single
series patch, unless you want to communicate something really verbose
or, say, test results...if it can fit within the patch commit message
and eventually the offline comments under the --- area a cover-letter
can be avoided.

Thanks,
Cristian
