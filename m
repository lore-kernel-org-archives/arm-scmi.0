Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444307;
	b=pOA/6d0RLpU5j+t0nGqa0pqvo6eF0a3CAoaki9H1JcTsKccOkHESlmVhD/5iANSw2muz
	 bvPqT9cPOkjZcl1xu+ZN9OfRgbG7zKUcecAFziSrIFSbem1rUSCkHp19RZZuZ9DQHO7e8
	 /Je1PuhOcyyTkG/8ejGSfVcrp2C9k+W8eQgSyQ2cEA+dp92qxjzWV1LVUmMnYSnX5VDEu
	 KvxoccINveXamnhQ5tcHnlEgC24q4hNjow/XbgDSZsGbE6enSQ5vebnpaJ4Uj/GH2M3Wg
	 doBs27lhaDnSub+R4ZBL97Cn6TBPcrp7cKQObswx02oF3ENn8vFDB+DNV+RK4wNi46A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LpWM7AcIjyRoQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=;
	b=Gwj9D4JfnGg+mvqYYQqUfxUf9B3sev/ARH91xgEnvDszR05WGrSrGtFEkt0WAP5aqVve
	 ug8x3JA4btjgoYxK8jmeMBDFIYs7wkLvnxB4wcy55iY4o+KsYMjDyzjaoySupR4gebBaZ
	 JKVldd+ubtlnEiVqt3GvcMBw+tIi+CeRz6+5JUtCSn+10CAB8dxBiQCfO1kK44S981w/H
	 Y3Ix87WJmTHaaf86WeLvDG07b5pTorfpKfCvt/mox8lC73i0AdydXEDKcCTOeLmflZH0U
	 +KD2opGhKYh0Kk6AAi1+4/LUBy6XD5wQ33y81wm1ISxgDMjTUzs6MkcU6f8ayFgzQuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1pivle4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AC9gIpPl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADC3606A682
	for <arm-scmi@vger.kernel.org>; Mon, 28 Dec 2026 07:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADC3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1pivle4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AC9gIpPl
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pIaY2618363
	for <arm-scmi@vger.kernel.org>; Mon, 28 Dec 2026 07:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=LpWM7AcIjyR
	oQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=; b=P1pivle46tzjLh32sa74GJxNrmn
	TaHkfaO+3xovluWqhKOeZ15WyOe60GKUahKDH91SpqL0FHkf7m0evGRFYdgupHTz
	lM67/JEa/rr4D+Zu4Ao/6s0jug9ACWnIHdL0jXJJD9fuHRseFoxzsZbcs5HMJc+3
	HaFXc0RgY+spHV2ABR3/GS5uWaiWIdgwmYiSx0lvWenziLP8CMdfdtPmRvVqpii2
	o/12hNNbox9PfvpG1qFOkwM1e+z0OjyStz51awQYBNOqeJ9qN7PM2YKTvdsso/RF
	dfkS7mB+wN3kMyN5xZgZ+VVeV1w1y/Vk2N64ZcL7RU7FEu8rxWfaQyrBWGw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vcr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Mon, 28 Dec 2026 07:51:46 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso4563041a91.0
        for <arm-scmi@vger.kernel.org>; Sun, 27 Dec 2026 23:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444306; x=1799049106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpWM7AcIjyRoQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=;
        b=AC9gIpPl01oWw1Ea6Z7A9WlU3+vuJ/+2Z0wj4wcI/9S6of4wfl7Yx2CiwLjnyNjlKS
         lOaL+Lx1j/n1go6prxKb0nfik4EUbIn4pzyaRRqlDIMI6sgIKxNvCUkmba/8sXppMW1A
         qGfIMNrYGbeq3sMl70dx4mvimlH4I5cEW7f7nvHU28vTYuIW4t2/j7mpCXcYIul99Icx
         9vrIKdI4aoDRxx+/q4EuymxpodDXm7icIgdMNk2VVVv711iEYJCb3KYSyReV9TABlXUX
         vb32llgUoWDvK9FOGQckI39+ipaUSogAzisbzbIByqgXxviyV2O2llmWr5QTnMWZ00Y/
         4f8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444306; x=1799049106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpWM7AcIjyRoQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=;
        b=WiqqzhJIm+mkVqUkQxXkHmgnBpgCtOATA3Z6HDYfgy6465UeNZ9oj6KMJglwVfArvw
         /eU6QyIqwuS2OzJX0ROiMBWtb7KGBSJFdFlTtyowtwkMbR0a5QYz4wGVJ8vnyLj13/lD
         wnuG4hJaXuRPKZrlygSqKAjpaM8zNtOCJVg748obcRfYfQSIwSOnOg7MB7geE4fhl8L0
         s9oG8g0QOn4q5K5vCMiYCBFTQh5l8KhbiHltSW6eK+G9LX+PhX04AKurb2jcxe0sqBkS
         aMrqIIz05uYtdIsUuyr7/ykU0a19/Ums4vWXnfBC5ds6g6GMLvQCV6Xm6Ae2fxY1GddN
         LjQA==
X-Gm-Message-State: AB4q+uG+97G6HA9GsdNUrzBfR6dr2sruRnuWk3epsX19JFAr/WwZ38gy
	eMiEc6Q12M4m1Ixh/dQUxBKVDmGJ93Obruwl1d0vmo3/6BR3wVgC/HJ+7ZK9hKs01xBDTHPI5W+
	0+Z/qVV3OTLXZ8XQJ31YyJ1OA47MDHZypoVqKQb/LJKDbM9wSkSbtPptGRdgdYg==
X-Gm-Gg: AZFdTZcwLFMuT/CSF3LUFMz8VU6wGUqj0QUmXLFZ12nvwCii8wb/WuBgnHX+R303F13
	1gM5L9GsI1dR6sHqm2VCsCJPCWA6NL8Cl0y5LWbZV5wWrHRyyW6J3Z1T3zG5ST5e+tVTXXV/eJM
	9OcCaAS5oOcFYOOTIpjLHGoz0gMsG00kJpGRspxpWbUqZewHzIOgA/DLl3mGthjjv5obEc7kiaY
	cSNSOdvJPcrS2y/8V2vkeHX1N2azLmuMYN0oIZZ6ld2eJB+jmGI+zt9u36PUDGdnDoYhf6yA6+t
	b7fzCw7u9IpL9dYZk2x+/qIAqfA2VqUhaZKkMYasia1A3NcA9izc1Q5WzkX7FvcV3cSlDVJojzE
	gOqUfNqm9GvTo5FI2/uJ/91ytNfMBsgkvkL7tI1BPW6RImine1gmQlaWUhJVwcXgnUuBgir3d3E
	zLpCc=
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr14760915a91.40.1798444305691;
        Sun, 27 Dec 2026 23:51:45 -0800 (PST)
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr14760900a91.40.1798444305212;
        Sun, 27 Dec 2026 23:51:45 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:44 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 3/4] firmware: arm: scmi: optee: Use scmi_chan_lock for the channel lock
Date: Mon, 28 Dec 2026 15:51:15 +0800
Message-ID: <20261228075119.171128-4-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
References: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b321512 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=WniqMUz2O7rHeUJTV78A:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX4lfIPuOnsT6d
 HorqaWp9b9jHG4XPLEBlFh17DLBeYlHwiDXslR3TNFMKRqbzZB3BViEUuRMoENQvPMe+QBCiFAG
 Pxa0a27zPDpRLTQdM0FuYRaE+rO0rIU9Oaen1bk42nYqCq102JJlNH/TaXgMrIR7EQG41WT2Zfx
 ED8+isy9lAw8KEAzMTFd5vaPspr1KFRyug9Tga9VOYVoVkQIX508fl9a7TzM+5mbNvjSwI6Js+A
 24VoebkfP/g+NGg0+/Ly4RaoXKz+8CVC4+R4+DlYx6kcfnxb2c/1MdoqU21Aog0FycQua/gG/Td
 vdUe7hGRwjXt6o2mUfSxonw7wddqp87ahEt0rxyDXJSt+6DVf4L7G1/LfLAp6X/Ej/Vfep6unLw
 yNSzW3qDBcyOWX0FEiGwn4rPL46v4ugXdVi5kGfz8wmvHBzyuUDQSVxD0UUmEWXkTCNdR0ugVNT
 ciadivGGN+g6M/d/XUw==
X-Proofpoint-GUID: AZKftXkLiHPZ2c-PsCwLPGNfIpP2-3td
X-Proofpoint-ORIG-GUID: AZKftXkLiHPZ2c-PsCwLPGNfIpP2-3td
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX+kWFPPosENu2
 GqkTGhV+opF1iWIR5Rf7Z1ckCQAxIuBE92znQFNnnZVnDp6pDNHN568b6fphymq000D87RqsOih
 ro+p4FEZXBC1IKP3gVeu8yeF8HQkStU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030

The channel lock mu is taken in scmi_optee_send_message() and released
in scmi_optee_mark_txdone(). SCMI Raw mode calls .mark_txdone() from its
deferred worker, scmi_xfer_raw_worker(), so the mutex is released by a
task that does not own it. On PREEMPT_RT a second Raw message written
by the same task before the worker has released the lock then blocks on
that rtmutex for good, as shown for the mailbox transport in the
previous patch.

The lock cannot be dropped earlier: although OP-TEE has completed the
command when .send_message() returns, in Raw mode the reply is read
from the shared memory by that same worker.

Fix this by using struct scmi_chan_lock for the channel lock, as done
for the mailbox transport.

Found by code inspection; not tested on OP-TEE hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/optee.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/optee.c b/drivers/firmware/arm/scmi/transports/optee.c
index c4e9f4a8242a..9d6f38f43ba0 100644
--- a/drivers/firmware/arm/scmi/transports/optee.c
+++ b/drivers/firmware/arm/scmi/transports/optee.c
@@ -106,7 +106,7 @@ enum scmi_optee_pta_cmd {
  * @tee_session: TEE session identifier
  * @caps: OP-TEE SCMI channel capabilities
  * @rx_len: Response size
- * @mu: Mutex protection on channel access
+ * @mu: Lock protecting channel access
  * @cinfo: SCMI channel information
  * @req: union for SCMI interface
  * @req.shmem: Virtual base address of the shared memory
@@ -121,7 +121,7 @@ struct scmi_optee_channel {
 	u32 tee_session;
 	u32 caps;
 	u32 rx_len;
-	struct mutex mu;
+	struct scmi_chan_lock mu;
 	struct scmi_chan_info *cinfo;
 	union {
 		struct scmi_shared_mem __iomem *shmem;
@@ -395,7 +395,7 @@ static int scmi_optee_chan_setup(struct scmi_chan_info *cinfo, struct device *de
 	cinfo->transport_info = channel;
 	channel->cinfo = cinfo;
 	channel->channel_id = channel_id;
-	mutex_init(&channel->mu);
+	scmi_chan_lock_init(&channel->mu);
 
 	ret = setup_shmem(dev, cinfo, channel);
 	if (ret)
@@ -466,7 +466,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 	int ret;
 
-	mutex_lock(&channel->mu);
+	scmi_chan_lock(&channel->mu);
 
 	if (channel->tee_shm) {
 		core->msg->tx_prepare(channel->req.msg, xfer);
@@ -479,7 +479,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	}
 
 	if (ret)
-		mutex_unlock(&channel->mu);
+		scmi_chan_unlock(&channel->mu);
 
 	return ret;
 }
@@ -502,7 +502,7 @@ static void scmi_optee_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 {
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 
-	mutex_unlock(&channel->mu);
+	scmi_chan_unlock(&channel->mu);
 }
 
 static const struct scmi_transport_ops scmi_optee_ops = {
-- 
2.43.0

