Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C2F606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lEX1G8VR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDcKheD6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BCF810E832;
	Mon, 14 Dec 2026 06:09:53 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A0D410EA8E
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:09:40 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE3evE93970395
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:09:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 oXkf6nJ9FPi09cuBC3rfeDrpRJFMuHnFWWaltQRjE8Q=; b=lEX1G8VRZdr4jPZF
 wGH+7zYeH2qHX6Xab/SjxHaRTv+gnsQmwylc77Yn6uuxodAbb0AcNEcWdnxbZ45i
 uPTjGk3Jr/SUFoTf9zWCJtDVvbGZLWlPK88mTB8VoR3IgDB5xaHhu6sYxnbio5Fc
 /xc+2lHvu+MlF3k280FtUNUNNeC6gaY7yJ8YPlXjhx2Fs5Mr/57EEOLCNBRfFo9P
 sul8ynINgIM2HyjpYaeUJS5JM4vw2t0zCcnOq3HlGunrE8H3ww25G43oVlmJh4OB
 vUMpQFs3c2dDEcaAsYVuAWJ1YxS7VxoyQdJvI9d6ZOp+pOGGUJ9UCxBLLf02f+18
 f2yTNg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygdcjbn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:09:39 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f05c68629cso18330975ad.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 22:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797228579; x=1797833379;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oXkf6nJ9FPi09cuBC3rfeDrpRJFMuHnFWWaltQRjE8Q=;
 b=eDcKheD6Q1ExZeiR8Zg4IVFNVzIPc31/UPM0gYyeiCtB8jx8dFR2g02rgQITXJgskc
 LKCliszHbiCaUCi/CmSspIr2kGnFn/sgQHVFZBa5ZU7UdCPGr1ETtN/iFejDLPiDoVGn
 7LGOrA6nthCSgLImMgjByJgv554CbsMdhgZN+W/cYWFczYeoHb7o0N9TZWo/w/xpqTBx
 rKb3fwadYzcRxjsGrt0rzXXcr5TWemhUbPI9WTn4fNooSoXJLJk+rPnjtKxTA3ToE7Jl
 u+LViwKYP9bKBtuNOGHH6qg0yeP/dYLKuXDCwOOFNHPnJw0qeJt4tGQcn37NBUmbKUdS
 AZlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797228579; x=1797833379;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oXkf6nJ9FPi09cuBC3rfeDrpRJFMuHnFWWaltQRjE8Q=;
 b=TDpbwkZiXo6viwhTQAk8g6r3DeiVOekMsirQBoE5Vh0tq62f8nQU5vbUEoKa5f+42a
 i7O8ScWWB2EzvPDSiCljJfvlHOT4pfy4zPOMPzi8uSxlQYseattlgeBpmHv9cQURSp3b
 /tq1nk/cu+a3ZBgGxF9da2W5gJQGKjgVFRVJeC0rlJfKQcJ+OI2QQQCvJZHN/uCDkroA
 SRJ5VKud4gqIGPvtooJ8WvjqImjm/RR3E/1Owrcdu8jXQpMLFFeg0fcHQrrtZhtWDexb
 dx9QIuUoIHQbMzPSqqGu/SkTn4qIZiKyNvkB9fOrhnTTQu5UB99/qb4HNl7ZQDBFlqin
 10iw==
X-Forwarded-Encrypted: i=1;
 AL+hErEylVXLIyu8Z+X22hbSF7IjIF9AXhajmBEarmpbucVpZgb9ajSxdW4B3bollUn77BRSDJooTugYVrU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHGJYnnYhVd+x8wMbp0ISlrPQ7d0A66npRGZGELE7V1q6S12z1x
 Bn2FdSYrJAHbKynm19WBbZNuEuL7dQqrOTMq/+QEZumuhCZAZJoYcY/Dgb6Dc4cDS1lR2wLIM1s
 iLAATBkbyIB4g/7TPqO23rQdnCBSxEOE5qR2sVur1gxpAm30wipuUprB3uwSuMWIu1EgAtEU=
X-Gm-Gg: AZFdTZemvBAtt17TlCUtxOJRt7pGxciC0dFvyFsyQaSFrkeb1JusibDNMtDnAJPPIDd
 3KR4jUWvQ6N+P5rD5TqsRNoIcDPZgfdeA190Xxc0kEhzsmSONSdHolcE+hOLryv7zgy9YCSqV9C
 3S7eq9++86AaofKFKZt1omGAaF0+SI4PByPHZh52DiFu3EM8W5E5sPH1l0eYZQS+tQeSOopU8Z7
 VdzgJ0t7ys/vH8RPJ4s/NuU/1HFqt0GJ96cMTnwKBxBzp/t5/oyHk1bMRkjnMoSDhJvUEiz5cdO
 ytSoys4eK1FoWLbhrWDe6SX7ulw57hKIqRfkAtD7AWcJFzNv9eZYYYuDZj3cEsdcm7c0X5eTyHR
 maLUAYUPxQTcd0lXEa03hAHuschKsw4LpJ+IvCo1tPtHTCU1pDGsWnbl8A5Yw2U9DdMIVFNmPnO
 PIxbEg2LSN
X-Received: by 2002:a17:903:26c5:b0:2e9:740c:36c with SMTP id
 d9443c01a7336-2f4a93dfd66mr39276925ad.41.1797228578734; 
 Sun, 13 Dec 2026 22:09:38 -0800 (PST)
X-Received: by 2002:a17:903:26c5:b0:2e9:740c:36c with SMTP id
 d9443c01a7336-2f4a93dfd66mr39276645ad.41.1797228578131; 
 Sun, 13 Dec 2026 22:09:38 -0800 (PST)
Received: from hu-parihar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307b73asm31829445ad.15.2026.12.13.22.09.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:09:37 -0800 (PST)
From: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:39:10 +0530
Subject: [PATCH 3/3] misc: fastrpc: enable SID pooling on the CDSP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-sid-pooling-development-v1-3-e2d93fe7640f@oss.qualcomm.com>
References: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
In-Reply-To: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bharath Kumar <quic_bkumar@quicinc.com>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 linux-kernel@vger.kernel.org, quic_chennak@quicinc.com,
 dri-devel@lists.freedesktop.org, Arnd Bergmann <arnd@arndb.de>,
 Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX4y8f0zuND8om
 oVuuTFiUTM/lo9Qsf7VQMNZkveZ0XQv97YNKSN1KvXb/JoJaULWDcrqFpKwJHstzaB6G3d+fYEs
 e9k3H9Fj1hqUx1UZ1We5l0rQm6uFCSKdSpO1cToTnH6lxwVOIs750fWMxzNPgAe4eC6UaT7rbLV
 3/z443kJeEG/pd2Cp1SpV2Y2oRou0SRDynzA7CUQOnjjZ7pMaEgQc/0NSU1vrviKFbH9GldA6V7
 +6GlCEpCgMsFp7CMw5pkKFe7b2mDGgEYf4OFE2oJ1tuIeBPD+TmpUufRRnEvp0mvJ6rB6vJbEQd
 6N9yHHHZbs6qynWMpxFS1W8YG8inEfyvsBLWUxHyaWb+HLfTvZ8EyJeA2CPZbr9zWnuRRV5DJtU
 E3Ogwq+X7y85rdf2HRJ7QpZBsRM6v6sB1RV5RZY+XY64pEHrMpendlbjaTMhEQIykoytjt/rZ1y
 LdWkaeFoftIjjckFMtA==
X-Proofpoint-ORIG-GUID: TH2cZ4kOTwedmAkw6jBBhF3o1t8m2fmS
X-Proofpoint-GUID: TH2cZ4kOTwedmAkw6jBBhF3o1t8m2fmS
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1f8823 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ne9P8YcmMPQixkRJrW0A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfXz9AJ7shnyRno
 2tYYRRcvl4/qbEUKYNIKnmTARXG0nNIODg8CA8fxF0zk1kMiE/rOZEk9WtD9NolEvMIUGw0VlzY
 F6StpS8cccPWQTJKprgS99BQzgauy8Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140024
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

Decide, once per channel, whether the CBs are pooled. The capability
worker does it before the device nodes are registered, so no file exists
yet and nothing can be using a session. Pooling is used only if all of
these hold:

 - the channel is the CDSP,
 - the DSP reports the ROOTPD_RPC_HEAP_SUPPORT attribute (131), which is
   present only on firmware that has the security change SID pooling
   needs, and the capability query succeeded,
 - at least two CBs are left for the pool after the reserved ones.

If any of this fails nothing changes: every CB stays dedicated, with one
process per CB, as before. No platform or machine list is used. The
decision is not revisited: if the probe-time capability query fails,
pooling stays off until the next probe, because the roles of the CBs
cannot change once files hold sessions.

When pooling is on, the CBs are ordered by their "reg" value. The first
three are reserved: they keep one process per CB, and any of them can
serve the root PD or a signed PD. The remaining ones are pooled and
shared by unsigned PDs.

Not part of this series: the per-domain IOVA alignment cap. The IOVA
allocator aligns every mapping to its size rounded up to a power of two,
so a buffer above 2 GB cannot be mapped in a 32-bit CB, and a CB holds
at most one buffer of 1.5 GB or more. That needs a generic change in the
IOMMU/DMA layer, to be posted separately.

Depends on: misc: fastrpc: query the dsp capabilities during probe time.

Signed-off-by: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 118 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 92971f7d02e1..f2fb78512b34 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -5,6 +5,7 @@
 #include <linux/completion.h>
 #include <linux/device.h>
 #include <linux/dma-buf.h>
+#include <linux/dma-map-ops.h>
 #include <linux/dma-mapping.h>
 #include <linux/dma-resv.h>
 #include <linux/idr.h>
@@ -41,6 +42,21 @@
  * only one session.
  */
 #define FASTRPC_DUP_SESSIONS	4
+/*
+ * SID pooling (CDSP only). The CBs are ordered by their "reg" value: the
+ * first FASTRPC_RESERVED_CBS keep one process per CB, for the root and signed
+ * PDs (any of them may take any of these CBs), and the rest are pooled and
+ * shared by unsigned PDs.
+ */
+#define FASTRPC_RESERVED_CBS	3
+/* Pooling stays off if fewer CBs than this would be left for the pool */
+#define FASTRPC_MIN_POOL_CBS	2
+/*
+ * DSP attribute that is present only on firmware which has the security
+ * change needed for SID pooling.
+ */
+#define ROOTPD_RPC_HEAP_SUPPORT	131
+
 #define FASTRPC_MAX_VMIDS	16
 #define FASTRPC_ALIGN		128
 #define FASTRPC_MAX_FDLIST	16
@@ -3107,6 +3123,101 @@ static int fastrpc_device_register(struct device *dev, struct fastrpc_channel_ct
 	return err;
 }
 
+static int fastrpc_sess_cmp(const void *a, const void *b)
+{
+	const struct fastrpc_session_ctx *sa = a, *sb = b;
+
+	return cmp_int(sa->sid, sb->sid);
+}
+
+/*
+ * Decide whether the CBs of this channel are pooled, and give them their roles.
+ *
+ * Pooling is for the CDSP only, and only when the DSP firmware reports the
+ * ROOTPD_RPC_HEAP_SUPPORT attribute, which is present only on firmware that has
+ * the security change SID pooling needs. If the attribute is absent, zero, or the
+ * capability query failed, nothing changes and every CB stays classic.
+ *
+ * The CBs are ordered by "reg" (the SID). The first FASTRPC_RESERVED_CBS keep one
+ * process per CB, whether it is the root PD or a signed PD, and the rest form
+ * the pool. A request on the pool is tried on its CBs in this order, from the
+ * first one. Pooling stays off if fewer than FASTRPC_MIN_POOL_CBS would be left.
+ *
+ * This runs once, from the capability worker, before the device nodes are
+ * registered: no file exists yet, so nothing can be using a session.
+ *
+ * It is not run again. If the probe-time capability query fails or times out,
+ * pooling stays off until the next probe, even if a later on-demand query
+ * succeeds: the roles of the CBs cannot change once files hold sessions, so a
+ * late decision would not reach them anyway.
+ */
+static void fastrpc_pool_setup(struct fastrpc_channel_ctx *cctx, struct device *rdev)
+{
+	struct fastrpc_session_ctx *sess;
+	int i, nreserved = FASTRPC_RESERVED_CBS;
+	unsigned long flags;
+	bool active = false;
+
+	if (cctx->domain_id != CDSP_DOMAIN_ID)
+		return;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+
+	/*
+	 * Only firmware that reports ROOTPD_RPC_HEAP_SUPPORT has the security
+	 * change SID pooling needs. Without it, or if the capability query
+	 * failed, every CB stays dedicated.
+	 */
+	if (!cctx->valid_attributes || !cctx->dsp_attributes[ROOTPD_RPC_HEAP_SUPPORT]) {
+		dev_info(rdev, "SID pooling not enabled: the DSP does not report support\n");
+		goto unlock;
+	}
+
+	if (cctx->sesscount - nreserved < FASTRPC_MIN_POOL_CBS) {
+		dev_info(rdev, "SID pooling not enabled: only %d CBs\n",
+			 cctx->sesscount);
+		goto unlock;
+	}
+
+	sort(cctx->session, cctx->sesscount, sizeof(cctx->session[0]),
+	     fastrpc_sess_cmp, NULL);
+
+	/*
+	 * The pooled session shares a single device-less fl->sctx across every
+	 * pooled CB, but each buffer is still allocated against its own CB's
+	 * real device, so coherency is correct per buffer either way. Still,
+	 * mixing dma-coherent and non-coherent CBs in the same pool would be a
+	 * surprising platform description; refuse to pool rather than guess.
+	 */
+	for (i = nreserved + 1; i < cctx->sesscount; i++) {
+		if (dev_is_dma_coherent(cctx->session[i].dev) !=
+		    dev_is_dma_coherent(cctx->session[nreserved].dev)) {
+			dev_info(rdev, "SID pooling not enabled: the pooled CBs differ in dma-coherent\n");
+			goto unlock;
+		}
+	}
+
+	for (i = 0; i < cctx->sesscount; i++) {
+		sess = &cctx->session[i];
+
+		if (i < nreserved)
+			sess->role = FASTRPC_CB_DEDICATED;
+		else
+			sess->role = FASTRPC_CB_POOLED;
+	}
+
+	cctx->pool_sess.valid = true;
+	cctx->sid_pooling_active = true;
+	active = true;
+
+unlock:
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	if (active)
+		dev_info(rdev, "SID pooling enabled: %d pooled CBs\n",
+			 cctx->sesscount - nreserved);
+}
+
 static int fastrpc_register_devices(struct fastrpc_channel_ctx *cctx,
 				    struct rpmsg_device *rpdev)
 {
@@ -3306,6 +3417,13 @@ static void fastrpc_cap_query_work(struct work_struct *work)
 	fastrpc_user_put(fl);
 
 register_devices:
+	/*
+	 * Decide about SID pooling once, now that the capabilities are cached
+	 * (or known to be missing) and the query's session has been released.
+	 * It must happen before the device nodes appear.
+	 */
+	fastrpc_pool_setup(cctx, rdev);
+
 	if (fastrpc_register_devices(cctx, rpdev))
 		dev_err(rdev, "failed to register device nodes\n");
 }

-- 
2.34.1

