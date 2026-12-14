Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236554;
	b=4yuVi8/X9ruaH+OhP1UgV52gNQnXPq4qOG3KkaeZNhLuzeExsLg9OP9fiu+URDeWyBT4
	 1+7xRAxDMC8gxUEaBdD/Ld5uaaxJwkWlLWhEJGxcfx+6tIDpHwGKVuCFYJSW8YDNe8L2v
	 ZlF5m0KeRI+IJ/AgWMx/y7w025Ni9u91bpwbzroiq2OtL3mIAjZwAD5AQM8FV/FtFnQJS
	 kuLLHoP8l9TdSIveEwGjQRKbuIhN04EkWxeXeu0XYRlSDXq4pq5P6wNLe/pONFAeRwCm4
	 ZyT6gosQgGCSb5iU3KN6ObevNjuALwVDRg+10ay6V57uq01bTMT66Wn2VxDYRtaobJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236554;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h9ERFhHfXO4HSkJAZqQVREVXPC6ee6SO3j1ft6PKvAM=;
	b=Lx0VpgzMwzaj+i0o7kHepkm9TbJilbZMFfHgCmOX2PzLk5ImIBYeEb0eu6LLdyU+LWNq
	 12J51+XTQOqZnrYX0N1ROUGW8XLHsdRlCyKR5gDM7XhXUwY/FoVErd2LXU/UkgH14EIts
	 hY1EaqNW+Ro1m35DBi1erCCzWr+qXg7vZPgCGn2AGJg47xVFXOkqB1oNVAzscMx7i0Fvt
	 DyyilcBlei5x5Yz6i5m8hCeDOd2RyQXCL9ubMxZaOZwqXHyMGFBLSDpM119gJjNnKMQrk
	 z1Oo82XqZ/u0zIMQYXcKpCZWH6bi3MucVedBuWSxR0/mig2Z/Iv9o7It7iAloOVWYHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=PkPOroxR;
	arc=none smtp.remote-ip=115.124.28.149
Received: from out28-149.mail.aliyun.com (out28-149.mail.aliyun.com [115.124.28.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17F0606A334;
	Mon, 14 Dec 2026 08:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D17F0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=PkPOroxR
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236550; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=h9ERFhHfXO4HSkJAZqQVREVXPC6ee6SO3j1ft6PKvAM=;
	b=PkPOroxRoOkgReI+I84AHR0tj6e5ielGRYyxQga63HbZ3x8huGX7LrcDMp+Vy+zA6O9Pix1KcJJ+8KVJL0OANL/ZtxTNlNLrXaQoQZ9N32iwDfYinGenS3dkUKz0aFXinem983+YDI46eLwq9QpGv20jDRtFCBZ3s8jWdeFNBFs=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1700599|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.105686-0.00673783-0.887577;FP=16317509142087005511|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kNQBRkc_1797236549;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNQBRkc_1797236549 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:29 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Sudeep Holla <sudeep.holla@arm.com>
Cc: arm-scmi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] firmware: arm_scmi: reject a clock description without rates
Date: Mon, 14 Dec 2026 16:22:29 +0800
Message-ID: <20261214082229.52639-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101643.1859615-1-zhugl3@xiaopeng.com>
References: <20261211101643.1859615-1-zhugl3@xiaopeng.com>
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A correction to the note below the diffstat of this patch.  It says that
the change was verified by compiling an x86-64 allmodconfig kernel.
That build does not compile this driver, so the statement was wrong.

The change has now been compiled in an arm64 allmodconfig build (zero
warnings).  The path it changes has still not been exercised at runtime,
as the note says: it requires an SCMI platform firmware behind a mailbox transport.
