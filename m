Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6570606A68B
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iXLdVlTL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OKr9wpPl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 402A81129B8;
	Thu, 10 Dec 2026 10:10:16 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6552F1129B8
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:10:04 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA7wdBm513334
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:10:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 bvI/AsDLDLU6JS13R7BWTcdsn90uCVKhq2bnZNDq7oM=; b=iXLdVlTLgphT81Hc
 aZPeLkNaL/O/cuLtB3iua1/In7hkO4V6Xq0fJPCux4fRH2fGnGstz/RxJdt73U0x
 PRV05PhScuo6sUVD7xi8R98tlRc49EH3mLivaC4nUt9ytCugStIzqSP8bk9E7CDu
 qC4ikQvKnxuozwTDPEFHe5hQG8ni4bplHrf4xzK+fKymOW6mOy1UIpJD0ABkJE2V
 XX/uK0Cs+hgIip3o50VDiNsTRedDIbcz8G2nEtnZZ/IOHyjaTnz7I0vr15POph9o
 JE4nNUOj24QlHPeG+18Igz+G1z2AIfwjKJxgYwOynsV3hzj4ZXExrNTAjpZfObya
 tD5XvA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k38wr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:10:03 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b85f5db031so453125a91.3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796897402; x=1797502202;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bvI/AsDLDLU6JS13R7BWTcdsn90uCVKhq2bnZNDq7oM=;
 b=OKr9wpPl67RMrcDv8vFi9q7DVSsF0LSvPHJxr++GfLMe5anpbkZigkwk3HJp0U0SQ0
 cAcdCb73w9pfrPwJy/gSs7OEyZq7qamT1buda/atXlZn2tCCxQ8/iTaekjQ/LygnzOHo
 NFPa+NIFMRO+/gl5x4rUNRkS/p4Ye/NbkB0es4ZH5OYFYXiJUqub5ghzV++Eoo86xq7X
 7PJBrLIEvhPJQwpUHsXFLC08q0Gy1dBZ7i/Iu03LcavuQS78ni8NK7BsTP8uDx3JE3Wz
 cZXsCSaOJUbu7kYBbMQL8lW4t/0Ou2r8Wm3MpVaiSyZGTRb+SSzlzzgUW0mdqd9vJ7n6
 5KjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796897402; x=1797502202;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bvI/AsDLDLU6JS13R7BWTcdsn90uCVKhq2bnZNDq7oM=;
 b=tubz4WCVPiQ1rL1gVWLYAc/U0ZJMbh06ToOv3Sm/hGC9vgumljjW3FCMeDOqpt+fNz
 1OCMxUl549utsIP13oN8tPWzA5qA+yAN0QpL/EQ97g38r1AhCV3cGUL6eXsX/L8cIefN
 Noo9I/fVMj/8N4o+DkfGmCDSV2g2KWMIpRByvArwAu5hg6vdLSifPFOUHua6WbhNG/k8
 iKZPxCseNFV0ErAr6OaivYS7APf0tKCK153AZyhUmIaeTYPd0Hh3dp4e9KZKKxBti1n2
 kCTLFkhln51EvQMyTWAsHylZabuMLO090DYwSTpi06VN+Kc9XexzMuCOMNVTEzLjqFOC
 2dqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGgzrzd4noiY/zrR0OtE4gPWbIcT9AvxGvmqv3fhIqi5j0l2RFQISej7GGvqd9+2WVF54uR83yi78E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEzf4nAIeVYazfn3QNjesuMc8TrK/EOj00sxqIYgLlWR6oP6xjB
 G2W81l5h+HtnGEcX9akaEf1jogr7knPE7GBtP23BznFqrrxVX+Dlqj88hWxcknL2Rp2JISHh/uz
 i5VBdqs8K2Oc7o0vUDEnK87KD1Vn3NU0d6AzkCDA/jt0GAi7MhN2P/YiU5A5RiDewq3LN/W4=
X-Gm-Gg: AZFdTZewwRdmbcMWqA631QzVFgP/kWGYX/S1diIKHJRR6PDvPE8m8IdyatyQbxe4ega
 nBdNkGlgTNK9JB+CSJwnoKV4Uy7cz8GeYZpMAYv+TlmIGJv61UImXoo2Hi/Wn9OmF6/Ymh0Cr1Y
 ul1HibxkuhK4Z30tDErV+n6sVRD8vWNbipFUqEdL1fuUtDTp9duMPsJ+WeZJlV2qCt2uNdDkmkj
 u5TXLgclJa1Ib9hSTpSzNN+ttpXFb84qiLmBOVwq5vUCA+xIkusDKh4X3Cb7j9rm2Y1EOAyGFU3
 emPo6d9GTdLgj0j9CvE5AqrXZvB7vbrsdXOAVM6MsCpgta0IlAV5P3/N70roTkqODFaLATxhwAa
 Le2ng4VE92j+q2JLe5qdGmzSxX+/egjHwQG8zWZJCqOCmRIJocw9++nH5QkI=
X-Received: by 2002:a17:90b:2f0f:b0:3b5:32db:11b with SMTP id
 98e67ed59e1d1-3b86f6ce7e6mr5584472a91.22.1796897402364; 
 Thu, 10 Dec 2026 02:10:02 -0800 (PST)
X-Received: by 2002:a17:90b:2f0f:b0:3b5:32db:11b with SMTP id
 98e67ed59e1d1-3b86f6ce7e6mr5584439a91.22.1796897401796; 
 Thu, 10 Dec 2026 02:10:01 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d398a1bsm3382830a91.8.2026.12.10.02.09.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:10:01 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:39:54 +0530
Subject: [PATCH 1/2] misc: fastrpc: derive DSP instance and physical id
 from channel label
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-1-6f6e56bac731@oss.qualcomm.com>
References: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-0-6f6e56bac731@oss.qualcomm.com>
In-Reply-To: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-0-6f6e56bac731@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 quic_bkumar@quicinc.com, quic_chennak@quicinc.com,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: UMBog6UTijBT17y541Zt30XNEjdoJ9by
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfXxKWR6HHW64wX
 au32P2XSf8Q1PJrdRZCqS9wvo9kBtcBRdXjrwcHg3w/qBPT34e7h6LHA1Y+7NBbBu2EGzzKO1PG
 6Z99gcEKgfdJ9xve8FdNYfPY4GK4vd4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfXydmCCCeuYNCB
 gBqqQFY+95k22O2KK4InVmhLxKpSt4lFHyAuvzp1qlatlKevMJ3BIYgP2TuXn/d4Avr/82XjwGk
 yp/WRn1SdAbbgPVDFKj25bKYneW7u2coYjwhlx0eJvkCCyXhXtC7opTq0RjRikOrHnS+hL7POTY
 yD8vG6BbxH8HiXq+ruzShNIM0tS30VF7gKjeM8J/APnKlPIyhC7MSABl+cVPgYc4fneNaqjhdZD
 1ugh+WunnoS1SXVsRE3Cdov7EOS0LAUIknqYOclD+4SOFtlCWKm9RGR4bsJRO5Vrrb+ZpleN3xm
 8PvTEEfC1ufN8yVQDzh1O8QgiV4+NmlUSj9kC34IqzCDP1Pj3hu+m78j5+Yfd3uEdiU8q7oWZrJ
 mDVc2miEYzfPUuRO7AXFjManPqE48DhRlkPALNJOBOnx53gaNFOxFlbe1hBzznv7Ew5CjXh5H+9
 Wom+fhokeBtcBMflM+g==
X-Proofpoint-ORIG-GUID: UMBog6UTijBT17y541Zt30XNEjdoJ9by
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a7a7b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=RF9CBszA4H4nG2jVvs4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100040
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The upcoming multi-domain context feature needs to identify each
participating DSP channel to the on-DSP resource manager that tracks
multi-core clients. Two small identifiers are enough for that: an
instance id telling apart multiple instances of the same DSP type (for
example two CDSP instances), and a physical id telling apart different
DSP types from each other.

Both can be derived from information the driver already has: the
channel's existing DT "label" already encodes the instance (e.g.
"cdsp1" is instance 1 of the CDSP type), so derive instance_id and
phys_id from it at probe time instead of adding a new DT property.

fastrpc_get_dsp_type() only classifies the labels the resource manager
actually supports as multi-domain peers today (cdsp/adsp/sdsp); any
other valid domain label gets dsp_type 0, folding phys_id down to just
instance_id. That is intentional, not a collision risk: the multi-domain
context code that consumes phys_id rejects any channel whose phys_id is
below FASTRPC_UNIQUE_ID_CONST, which is exactly the range dsp_type 0
produces, so such channels are simply refused as peers rather than
silently aliased.

Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d..b5acc37c83 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -340,6 +340,9 @@ struct fastrpc_channel_ctx {
 	atomic_t ctx_seq;
 	u64 dma_mask;
 	const struct fastrpc_soc_data *soc_data;
+	/* DSP identity used as multi-domain context peer-info, derived from the DT label */
+	u32 instance_id;
+	u32 phys_id;
 };
 
 struct fastrpc_device {
@@ -2620,6 +2623,42 @@ static int fastrpc_get_domain_id(const char *domain)
 	return -EINVAL;
 }
 
+/* DSP types as defined by the DSP firmware; used to build a context member's phys id */
+enum fastrpc_dsp_type {
+	FASTRPC_CDSP = 1,
+	FASTRPC_ADSP,
+	FASTRPC_SDSP,
+	FASTRPC_MAX_DSP_TYPE,
+};
+
+/* Scale factor the DSP firmware uses to combine a dsp_type and instance_id into one phys_id */
+#define FASTRPC_UNIQUE_ID_CONST	1000
+
+static u32 fastrpc_get_dsp_type(const char *domain)
+{
+	if (!strncmp(domain, "cdsp", 4))
+		return FASTRPC_CDSP;
+	else if (!strncmp(domain, "adsp", 4))
+		return FASTRPC_ADSP;
+	else if (!strncmp(domain, "sdsp", 4))
+		return FASTRPC_SDSP;
+
+	return 0;
+}
+
+/* Instance id is the numeric suffix of the label: "cdsp" -> 0, "cdsp1" -> 1 */
+static u32 fastrpc_get_instance_id(const char *domain)
+{
+	u32 instance = 0;
+
+	/* Skip the alphabetic type prefix, then parse the trailing number. */
+	domain += strcspn(domain, "0123456789");
+	if (*domain && kstrtou32(domain, 10, &instance))
+		instance = 0;
+
+	return instance;
+}
+
 static const struct fastrpc_soc_data kaanapali_soc_data = {
 	.sid_pos = 56,
 	.dma_addr_bits_cdsp = 34,
@@ -2785,6 +2824,9 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	spin_lock_init(&data->lock);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
+	data->instance_id = fastrpc_get_instance_id(domain);
+	data->phys_id = fastrpc_get_dsp_type(domain) * FASTRPC_UNIQUE_ID_CONST +
+			data->instance_id;
 	data->rpdev = rpdev;
 	dev_set_drvdata(&rpdev->dev, data);
 

-- 
2.34.1

