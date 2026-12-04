Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391651;
	b=adFPN4lbI6wbBCJanSwXQoNh0PcK6dTDu/MNUKTmsH4H3qrzPl2sl+Ao8/DtsPiSjdMm
	 jlU09ejPEQG5u2m84Lx/HM58/+jMPjl0GljoLj5EQ+jd2l6z+cont0THiNTahX7JfyCEp
	 Z7K2TobIZVGx4fwDwvGiEHP9m9icHrKYQaAByScgPUb0TupwyspOb/7oyyaqykxNORTHa
	 GtVqzOoCEUzyhbllXOBMsKeuqDSJKTLTnPC2w6MIkgPWAKVhnmm2FXBRExq324ZCNwifQ
	 jscQN42+jOluoJggeh0m60dGAWaJgrmzko6PbI5vpBPnzjxS83sGAUaie0HwIOrHwag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391651;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=92XysE0r0Lbi7tw4c1JKGg5Y5VblCXKcfV+hbODuyUI=;
	b=ZY+SIiopkZ+ErCf2Qw4Y4KUV3SO5M3jjzB61gc+xOGe89LO1y5HDycFONXG5S71tUKHB
	 v+483b0uQXcYwPMnC0VrD6zZIKMDxj1ZBiPetMF1HwXa6Ixf8FwF/zmY3GulMUqx0OugQ
	 rlwlPy94cMzV2uB2pZnJx44FkJuf7+GDrLGR572G5zxz6h0goXUrjEIvxg/U0O1DZ2YaS
	 on/RlS8w4YY1G35tWGnLz+q8l5bL5sKZSt+R3NkUdceMFPWHuiGKlpq/sHJJnvO9bauam
	 gmp0dNdGPUCmN/WEjnsIU5WuB1SUPA87viUSyyMsSbUZWbiAYUgvQLaEUQIiuXbyHgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sv5mkdpZ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93DFE606A32D;
	Fri,  4 Dec 2026 13:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93DFE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sv5mkdpZ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F275114BF;
	Fri,  4 Dec 2026 05:40:46 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0679C3F632;
	Fri,  4 Dec 2026 05:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796391649; bh=xhknuvvukk21LFxj7wjiMbBCyOSLjOVo6VEPDMDRtIo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=sv5mkdpZTjwFmb7m5Z8nSgC87yXVpzsywhCrb7ZyqT5e+75Nd1QnPT73GnqiNhEnp
	 VWpIliWfcMe63UkcnC11N7dS5GFLpL+LicgZjiDpOgKmd+ymG/6vn20HbAL1M43Yr+
	 XXPr/ONWK6DddD9Fa2T7ZLSIyCiyJ1+G1FRWR7WI=
Date: Fri, 4 Dec 2026 13:40:44 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Philip Radford <philip.radford@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org, sudeep.holla@arm.com,
	cristian.marussi@arm.com, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v1 1/1] powercap: arm_scmi: Keep protocol ops private to
 each zone
Message-ID: <axLC3Ct9EqaC_2j1@pluto>
References: <20261202083635.619055-1-philip.radford@arm.com>
 <20261202083635.619055-2-philip.radford@arm.com>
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
In-Reply-To: <20261202083635.619055-2-philip.radford@arm.com>

On Wed, Dec 02, 2026 at 08:36:35AM +0000, Philip Radford wrote:
> Store the SCMI powercap protocol ops pointer in each registered zone
> instead of a global scope. This avoids corruption for any previous
> zones' callbacks upon failure of a new zone being probed.

Hi,

> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-060984a3-ef4a-4e64-96d3-91788c93c300
> Fixes: b55eef5226b7 ("powercap: arm_scmi: Add SCMI Powercap based driver")
> Signed-off-by: Philip Radford <philip.radford@arm.com>

LGTM.
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>

Thanks,
Cristian
