Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765659;
	b=Kr07WamBIpH11ukiMLgQyQRoGn0D7L125i1o+x8jD63L51LLrBNAbnej6HCnsrYaQEG+
	 aDfs1Qg8H5VrqJLP7haGqJ7GpNWQwoNrg85Sapl5Nul37n7jO23YWtvtccXqLkkIRm8q+
	 uxLR5YrWUvOaYWK0lM+VRrT2werYn+fj6RMMLBKcJn6IbSTkrZR+hncuUmPY8bhOtcz6G
	 narr7d/qzFZBw2X5dcjViTE/+pm+7mGp4+GEJitOi8YJOha6HfqRwoOkQF7n8YxXzgJz8
	 3BwcVQJu7151iBa6A/1A/Q7tIDMs9tgVnfUw2TFBE7i5+QKBRmjBEhnW+3hIv5/dNUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765659;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=wJJMKC1pPkXR+/lv8nMbI4vxzTUejpi3OcgAO4WkGwY=;
	b=0Zvf9ryAhvnC/VZFNjqJjQvp4Dor9qCKFiDHLIc0UibiFYng5P3r4s4wrOXWmL7z1FtX
	 2rEYiYkzy9hKTpJIzSSYFbGRlW4ruI2nmsWiKUFnjs8YdyGhgxaMbHFzDfVGMQfHOIOhj
	 6NPKS0FlDlw9vJqWFRDikCRYci8SM4bTjtH99puVUfPZgBtHnPm2FB/2EA5KjF9urEq4G
	 i432sruPiuiFR8k8l3gAsU/rOYYT3O6pcs/7MtqvPpX3qn1vGawjpLzKHCYxebYdwjMPW
	 VT0ZccCA24bstcRU+BN8kNlrF945ZUsfWfCivEenHEqfLuQyrsinZ/eES4ejc6TOriA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FzCSkDIw;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB50F606A330
	for <arm-scmi@vger.kernel.org>; Tue,  8 Dec 2026 21:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB50F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FzCSkDIw
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id ab1jxKH6vX1kwb2pGxsks1; Tue, 08 Dec 2026 21:34:18 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b2pFxluQcdTimb2pGxvtN4; Tue, 08 Dec 2026 21:34:18 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b1877da
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=VwQbUJbxAAAA:8 a=JKehuDfFQZTrFoS_TUgA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wJJMKC1pPkXR+/lv8nMbI4vxzTUejpi3OcgAO4WkGwY=; b=FzCSkDIwpwuv7BfhNg5hfwWEml
	CD2hJy+S4hAY4ZAcqd1KdBLWqH8Jk4CodI/O3F96JQP4Dd+eKHEjUD9nXh7ZI2NuhddsdG/zsE7/M
	luPn2WH4I7H7Vk+UTRM/tBPfds3gVHDSLJs4kraAJGPCYgFDPoO4ZE5bANtfVSmb5tON4J5XL45SO
	fTlhl2BDkqvw1hCjlKutNe0vUCBOJJg6e6mv3IupgeEkVv0rUpvEGDsD3Ku82clPUGovH7Xng2LTf
	jIlO4ETSPOVYQLjJELoTG5i2PX89JNXA6Vw/BIyWYrRlk0FnHqlW72sywBlStZhY9VAKnrnoZqPvb
	LLJydmbA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:47056 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb2pF-00000002uaD-2L4I;
	Wed, 09 Dec 2026 03:04:17 +0530
Date: Tue, 8 Dec 2026 13:34:16 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: James Buck <jbuck2005@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH RESEND 1/2] firmware: arm_scmi: sensors: Report a missing
 SENSOR_CONFIG_SET
Message-ID: <d7bd656f-6635-4be1-9531-f42a4520bfbc@roeck-us.net>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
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
In-Reply-To: <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xb2pF-00000002uaD-2L4I
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:47056
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 12
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJsTAobwoaPe0O7odBErujqhhREgZ7T9sTepDbW1iFR8axs2smRMVi4AEv7L7Dp1ju4UJq7df2AdOaRhoiXUCU9yw8LTK/pNRcjRjmGotF62wtj55hqh
 kzU5jcTJYWZnEPyJizWZgkJgyxbuBkTaOR8CDNi/XsmU/hm8cLAShzXV/MqCtRLy2kT01IZ9SnhkU1vtRnNzo9NY+C4Prf9Tw7F2p/BC2VU4cwXLhAyVOOeq

On Tue, Dec 08, 2026 at 03:26:52PM -0500, James Buck wrote:
> From: James Buck <jbuck2005+linux@gmail.com>
> 
> SENSOR_CONFIG_SET was added in version 2.0 of the SCMI sensor
> protocol. Platforms that implement an older version of the protocol,
> or leave the command out, still get the request from
> scmi_sensor_config_set() and fail it with whatever error their
> firmware picks. Callers cannot tell that apart from a real failure to
> configure a sensor.
> 
> That matters since scmi-hwmon started to enable every sensor with
> SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
> such a platform it now drops all of them.
> 
> Ask the platform once, with PROTOCOL_MESSAGE_ATTRIBUTES, whether it
> implements SENSOR_CONFIG_SET, and return -EOPNOTSUPP from
> scmi_sensor_config_set() without sending anything when it does not.
> 
> Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Buck <jbuck2005+linux@gmail.com>

Applied.

Thanks,
Guenter
