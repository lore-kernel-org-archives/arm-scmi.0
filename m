Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116129;
	b=1IKfn0vI6ypQ0skcKTtCuKvH213x7BLdxDlDnwN/4VveybWDxNovqcDezmtW7k6ajMrI
	 p+jD4M4MOFsh2gRQqV/V5Abi2S7TcXajcKArgEfVFmh+bT5PE9qwMvs0/ircPvj4hmQRy
	 TMI/DNOZqJQphwoEqihYJDvCImcxTuEUgK9s/bR03OtTVrMOzPUDwEtCJowHV27o6Sia0
	 t1AUFu7K/luRUlCXzRSqj56k7kJNdprdmqNbCvCmYmKReHc6R+eqffID0lObN6eO3+Nc/
	 xMo1YBr7Cdb5pR5Iv0lT0/y4T//k+CK5OoBvQrnX3OpTEcG21XQ/jwn/FUjiF+vpfjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116129;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yMEBmQ54rpQTHzQ/lxQ7Vzqz+KEEe6JtOLTsgaLxncw=;
	b=cHhksUIkN6kiD/zszjBG+IPCp0NH+K6uLLSirBxpakB9mHrpfzkMPZ4HFyBeMclh+y1t
	 KQJclF79/TmIXePyTS0U4T6jBQ7HgW1/EbzfJCCQma1fJUkN3dNi8wudcxZ8elL/8Gt1X
	 Jknx4GXtn2dJze8z0soCA5pZLNmH03mVni6IPqrWNpANxmi6jYr+8bjxkBDCB1y524ZQR
	 rhgqmbTfmbzDIdqaNtYHmZE/cdCYBxyOhmJLbZbLihihUQakcJEgVV2JLhf7inlizZOVh
	 0XohZiVm8oF8/e3htDiMRvK/m16OR9Nv77IvXFNm3zBOTk9z26s5BOux58wnltqAGtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A0D606A31A
	for <arm-scmi@vger.kernel.org>; Tue,  1 Dec 2026 09:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490d59c3edaso7847389f8f.1
        for <arm-scmi@vger.kernel.org>; Tue, 01 Dec 2026 01:08:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116127; x=1796720927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMEBmQ54rpQTHzQ/lxQ7Vzqz+KEEe6JtOLTsgaLxncw=;
        b=bI9mV2VzAlY/lCN1Z8fnqE8MhwqoeXjMZqSpddyNAr+Q52fKse975THL8QSOFs2Xiz
         TQ52tNlsuf+oA5wAMqpZ6UcjHGvO07fy7z9swfhfel4gNAZ+q7WE0xfgle2dUtzr/xjy
         33zfH3X3jkoXiW8+AyznCpz91qCuRcoxrTnsswIJC1kUYOLvQVkmqORPzEG8cZbi9Oa/
         q2Ziz+bRFC0+zvevDcJbWjF+uuujDeoDuKF+DEV1LNQxgqDYVeq3lD1TR6jjUYMlfkE/
         BIhaL5sIZp3rrdxf6JVttA42Bt+SQjFsrJ4p8p8PWJCwaurQf1hpJMtZGEHoJmfrpLfY
         9Xiw==
X-Forwarded-Encrypted: i=1; AL+hErF1ARMmbwQYX+D4r42Xrtbw1+Zq8Xsf+EDoWRzSofEH+uQi3A6uX1KSeWAbc9Qbe+jsbsDMqgZtCQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/aE79Mz7ujDlB/ooSxF4YtgZ8q0dxbHcqKHOLY/wQLM/8/FbYP
	7/SBYPu7vyBxVPF9zFg64i4lKcOrTrj6TAVF86uIgrxkWzew6UYM8YZO
X-Gm-Gg: AZFdTZct0lVHV4LQOLBlvb+EQJQfM5oirLTACFIBpByVxgGI4hNGDDsOI9sr713b2cw
	qLzCn+ZWQmsICFwmqA5edMcSffGXYRdEoA0LkaxX5rYL4FXAdqbc66/j9mjo1sJ4E894GZnHpTv
	xcX3mKM8NNoj0WpPPvUFu952OAoiHyRoPZKVTqDbrgFvUvUdUlQTcllMKw4PsnX+Yal7OFdSkMf
	fmvjnna2/lRHdiLUfR/iWvUR27k5D+Q3dvKo3XXCynZ+uMgbKLq+2lNa7K8TIeurIHvz3Clq+/3
	YElD7Ea3E2/+XDjjLt6H+lOefeD3EWBY/3wPURfsV4Osn6cBbRf/pEBktdhQMtBGxSZKhvc7P5f
	LGLVqBjF54PXdTJuPxF6gzwiSUMZmVif8eKitOUHe2yUpPfgz16qTJzCY5Od4ooLEMxF6V4VLka
	2HwEkXEWY0b7L45OTca1G0Sd/GbS2EkmSBNEAS9NZicXxS4JDwP5IdHGqqJB8+qHiy+UrDUHr/D
	QCcjvbRLwIJywuxMNNrybdm9FaCPVN67/UoZ7OlvKCM/SUBD+juanFpdOUAjua247tqsFjicKEo
	lR0gDPbThxv0EpPIp99PsL1WOfOGxTyRTR3y8SK+EYNjyEC9qlqD874DTDLcJt3PfTb0SJdmrug
	71Ivi9pxlraRmVvm6RyWHm0A8VlUapzItkoloOdsfdS4oIA==
X-Received: by 2002:a5d:5f92:0:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4aa590a4fd2mr81075268f8f.24.1796116127015;
        Tue, 01 Dec 2026 01:08:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm79754364f8f.14.2026.12.01.01.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:08:46 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: cristian.marussi@arm.com
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	sudeep.holla@kernel.org,
	philip.radford@arm.com
Subject: Re: [RFC PATCH v2] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency
Date: Tue,  1 Dec 2026 09:08:45 +0000
Message-ID: <20261201090845.126033-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129193702.3730319-1-cristian.marussi@arm.com>
References: <20261129193702.3730319-1-cristian.marussi@arm.com>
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

Hi Cristian,

Works on the Khadas VIM4 (Amlogic T7, firmware 'AMLOGIC:' version 0x0)
with next-20261130: the quirk is enabled, SD and eMMC probe again, and
the board boots.

Tested-by: Lucas Tanure <tanure@linux.com>

Thanks,
Lucas
