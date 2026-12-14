Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236560;
	b=QACXYeQVUBZqBkum3XBZuiv4Tg1xV6FenqNPqUhvYuflGUa/dA7YK78sk+E2YkJUlb+K
	 XP0aFj+BnlwT59RMRF7VWW+wPQfkGldVbxMmD+xXNaZGLGAyiOx/fYeSe1H7vye/fMGQJ
	 10iwea/AoVMpGCqzqaokeE0JTVlcOc9mvs4pxXFjMoJruHXmNDq12zRf8jsWkgMrICogc
	 6of/XiYiS7NaJ41/9YF+9UY2QZ61NjojG3Favi5BsKMkWgHLuCjBg4zupW9yiodqaclGm
	 /li7WAdYOsSMU+shFvyioTEDX2kHXDenUeCBKCgxQs8wtGq8TBSouK1CQ0ZNPIq1n/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236560;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h9ERFhHfXO4HSkJAZqQVREVXPC6ee6SO3j1ft6PKvAM=;
	b=BS7kyZSZWQ/tb2nrj8VSSXRGZv26ew/SkNJ7zjS3m2qjSZsrXy07ClxyNGpCjvpaAP9I
	 FAx9bUt8tfpKPe8A6uXEDWGUhVGebT53J+agX2kKKWOqSIQiD+cz6JiiJu9FilxXVK+ty
	 uHHs4MQJ4y41v41HBGP8bZnbT42R/v9zjN4Baw9giaOW8mnWRNoJCDGI+W1RDegnHBnXV
	 ZGJhuUbZv439kq5XkSiOdLD4vGtfcmTu7OJd872S+wZ6Rb5FW4jDb7Wy016Syiw9iF1q8
	 t1IUerUFYfUj1TGXe7KifeYCTcMxJjwZyettgxs/cXw1uPYmVuO9pyilGZBFrPHhxAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=TCxfqQpe;
	arc=none smtp.remote-ip=115.124.28.220
Received: from out28-220.mail.aliyun.com (out28-220.mail.aliyun.com [115.124.28.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468CD606A6B4;
	Mon, 14 Dec 2026 08:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468CD606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=TCxfqQpe
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236549; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=h9ERFhHfXO4HSkJAZqQVREVXPC6ee6SO3j1ft6PKvAM=;
	b=TCxfqQpein9vcBA1aOvT/J7G0G5o3qey5kU1fPj2zWCjXPN4jmuJyih1MJCcBSRBDB/mXmc0ZE94YnaA3J5sceuW5FuvrIds3cm7OzV0tPryv6mbdLIeZg7IJMAoQPhktFYa+CE9J8MOVYsb8mhHW5J0GrPNe4FwBf+tJiT58/o=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1512805|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.084845-0.00537644-0.909779;FP=16352979395928962375|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kNJvO8C_1797236548;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNJvO8C_1797236548 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:28 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Sudeep Holla <sudeep.holla@arm.com>
Cc: arm-scmi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] firmware: arm_scmi: check the number of update intervals of a sensor
Date: Mon, 14 Dec 2026 16:22:28 +0800
Message-ID: <20261214082228.52618-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101642.1859582-1-zhugl3@xiaopeng.com>
References: <20261211101642.1859582-1-zhugl3@xiaopeng.com>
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
