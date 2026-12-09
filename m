Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828311;
	b=Z1kwqvQmbZWQR8TbMorvEU2IQZc6MttFWkTd3srrL1BWdT4xlo9hSLQHIM4in5ARvXmc
	 xww9rF3YgcTbq1uzUHZN4eodeV4Z0BQxECqruFW7MXv6SQOX1X9SGpPxd+0NhV3E/Bh/c
	 lUFxvRZ4rlViNY0UFwRG6MC6SYn6ho5qWLwhsGgwjKek0u5CtFO6aTlqcahQkG7JUax1v
	 xvG3BRoXCwSwu/nf1PlvAUTGzmm/Po35inyVSVVtdmUTAvTN59x6r+z8duTBaNLwj+FYa
	 Jp0vb9azYhP/RfFiQQU5HXcgoZ2ANUJbOv7PV6fBHIx73pPIjvgLwlNr2S6UWf9NpMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828311;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:
	 References:Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=SIKhxYbJhOG8cEyHENTCYBAtg1yTkQS2vG0gBVjLkbg=;
	b=qzvfL4LOyL1lJ7kfkC/SfAmEOL65O8k8fIABp954OsNwvAfVtRrQBhcYDXqxRoMIf43m
	 H86wl3yfsEJJVrEfejFvKd8uZT9//+SY+fd1H+hDn51MF8cjeYdqKgW05cVQeIJI2YVQ7
	 2eCLGeMzyfJMT1N1qDSzQTRRD5oWhg1Wi28pBMCyfGZT7yZUE6XdTwU3ewnz9jFG/BmJq
	 cmEGMh0xsr45vQG7HYBq4PO31DqxU4WcIrPENjwUE6cdG3jRV52Dvw3CvoPMsXLEcFNJ2
	 krtj1WgToGHCnBF2mf3Ac8nJVbP/U0kbBpWGD8BWPx5jAaYy34NcXe3RIQSeaML2KYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=KFG8UJtV;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64199606A31D
	for <arm-scmi@vger.kernel.org>; Wed,  9 Dec 2026 14:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64199606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=KFG8UJtV
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id bI9GxJCbU4vCDbJ7lxOgQj; Wed, 09 Dec 2026 14:58:29 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bJ7kxcmjNDPUgbJ7kxSV6z; Wed, 09 Dec 2026 14:58:29 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b196c95
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=VwQbUJbxAAAA:8 a=daLRqiPKYAAgf5bqWFYA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=SIKhxYbJhOG8cEyHENTCYBAtg1yTkQS2vG0gBVjLkbg=; b=KFG8UJtVD6UM
	wDGidF4FbQEPWKYweHjboonNj4ubyK3cSc5FzXhw1MvqBYyuw5Cw/bfaE4PAQR4Iga3LP5oTWy6zo
	hwbHKpshonvfJoGmP+ej9dH5DJngYkr+PEd5xhLSzaWPQKMeafI7DI6XIaO1fJq2nkaKEf/fWWl8C
	g+htnxsgcfcNtnMnJQD8J4Il9F23iE4Du+ZhL4+BJPvYs8fP+6XxkQxVz85gUkWF4Nrdpg9UG7MBC
	XIhLZFw1Om4Res0oO6JINHZ5kj8RvG+pBu51JmHawbfUlJE+QP+c2vnnsfaFGzQEF48lt9bKgfwxM
	7lOzI3qrJPRQWWx2iViuTw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:59108)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbJ7k-00000002ySO-1FuF;
	Wed, 09 Dec 2026 20:28:28 +0530
Message-ID: <719dc299-b231-47b4-87a1-6c5c7c13b840@roeck-us.net>
Date: Wed, 9 Dec 2026 06:58:26 -0800
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND 1/2] firmware: arm_scmi: sensors: Report a missing
 SENSOR_CONFIG_SET
From: Guenter Roeck <linux@roeck-us.net>
To: James Buck <jbuck2005@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
 Cristian Marussi <cristian.marussi@arm.com>, arm-scmi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, James Buck <jbuck2005+linux@gmail.com>,
 stable@vger.kernel.org
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
 <d7bd656f-6635-4be1-9531-f42a4520bfbc@roeck-us.net>
Content-Language: en-US
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <d7bd656f-6635-4be1-9531-f42a4520bfbc@roeck-us.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbJ7k-00000002ySO-1FuF
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:59108
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 6
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfD06tieLaZnnAfcdu/d8bPjunJLm/p/Dqk1b9JfDdmDwaqUe0kopIB23itDdwmTWD0cTOm+JeFPVG75ZGjgONRP8LHUiinMWNTepKF7AsJhmhY/yQIwS
 +irQKcZo6Ds6gANzdK+/z5frcmGNKZWjo00xTufG7D7kz/SnZ0Cg9oUaG7s0jTSZSp6Hr7sk9/gg6wFJkO0bWDN/bhJvp4HQ7vH1UuejprJJiSssResViZ7U

On 12/8/26 13:34, Guenter Roeck wrote:
> On Tue, Dec 08, 2026 at 03:26:52PM -0500, James Buck wrote:
>> From: James Buck <jbuck2005+linux@gmail.com>
>>
>> SENSOR_CONFIG_SET was added in version 2.0 of the SCMI sensor
>> protocol. Platforms that implement an older version of the protocol,
>> or leave the command out, still get the request from
>> scmi_sensor_config_set() and fail it with whatever error their
>> firmware picks. Callers cannot tell that apart from a real failure to
>> configure a sensor.
>>
>> That matters since scmi-hwmon started to enable every sensor with
>> SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
>> such a platform it now drops all of them.
>>
>> Ask the platform once, with PROTOCOL_MESSAGE_ATTRIBUTES, whether it
>> implements SENSOR_CONFIG_SET, and return -EOPNOTSUPP from
>> scmi_sensor_config_set() without sending anything when it does not.
>>
>> Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
> 
> Applied.
Sigh, I did it again. Sorry, too many patches, and the 0/2 patches
pointing to hwmon distracted me. This is a firmware patch, so it has to
go through a firmware tree. Dropped from my queue.

Guenter

