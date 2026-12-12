Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CF1606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7Vzfbdu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evJjHNXD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78AC810E4E5;
	Sat, 12 Dec 2026 05:25:32 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5532710E4C6
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:25:21 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58Uji2602706
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:25:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ImRI4IkWxhqpeyjd1HaeGzn1kyFV03sFfmbnY+JdU/M=; b=C7VzfbduTagr2Rlm
 Q4fgbSin041dctBCcjksYxeUJ+WssyX423w82TOpWoDeqrlSanAFyHKvpnRwbSR1
 BcSj7a5oAl9zHleo1nY4jnCCxBPOZtVoHcFJhVlhApWk7kvOyYxFWlaB14tm79Ej
 lGwdGE7O/NrCI5lO4PCUg2gxjhedVRxSPKJ5BaVvUhHvjI2msypVTsR4KH9VOxng
 kQ4NvNj+9h5cbmpyxQGvMWWKNtzFgUyrII8N+DWXpzzTI7r1S7SM8xtXWpkVoS41
 VN0k58+x76ZV/e33Qz87xUTI93hA7sSujyENwaDCggV0+YuyjPIhJMa5OTfCT5Wh
 MRWQLg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt01n3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:25:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b7f8421792so488901a91.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797053120; x=1797657920;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ImRI4IkWxhqpeyjd1HaeGzn1kyFV03sFfmbnY+JdU/M=;
 b=evJjHNXDUo/64yYMsdBruHhAVLcfnZ0cSoAE02c29B+RZ/DZsOIp7iDyker83CVc2b
 Yu0AMSRn69oUa1KjyauObuFRxtadFy1R8Q2CVXCmYwo9H/Bdv0hv4sKMGeRBEZYi+Yb4
 mJ7+LVO4xmhZBddxz8LyRsFMfVkG8OprVMUyeRb6IqxKFqkog+MT4pqtd1x6r93SLHyA
 tGb5n8HZCidNX2MGLy/Hm9cKXiaRT7vvOG4tDheWQkQvL0O++v/nAX8INPtmr+kUYBMH
 DxP4aHMRRvpSUrbL7R6zvk9t+x/8U+Snry4JKxiZ9mac9lAfsA64XSaRRTtjUrRYM8eY
 JnpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797053120; x=1797657920;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ImRI4IkWxhqpeyjd1HaeGzn1kyFV03sFfmbnY+JdU/M=;
 b=DZG9egX/+DmkYJlz5w6FALB9qhIalggrKwrtApUJx8sPFm6gkuktnV3Z3qQjr1/Jxt
 +vSipaiUIdJNd/yjuLJtkfNTukcHvLdBOJGkAcfdHKfvkWqCkERd17vpAMnwCkz3AQEq
 cgFOxdJj6FEwh7xq+U2CuWX+xkxopfi0K8CjGeNRaywKnqp9OrU6do/QK+ST9N0+V+kP
 UytIGF8t9fnfGO5z1W7NZm9acCe7wlu7oMeS7CLO7pMcv1rGSvRFAs+GUm7y916W3sF1
 eViNcCkltPeiN4/GnbLaUXjaETfAdNj9qeXYcn1fGwnebz2Z6tWkKzkiWq9cdpNBOMqu
 b+AQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEFisUhY/onyjLPLQiyTwbxT+BsQfT/MZHG8y2MXArQ7SW5YYQ0tuPjBWYYnxX0GLP00FLtP65jMOg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFLMlZkrdnks/qL6WFWJkobT6s37U8Am2BRksr15o/xsxAVKNqV
 pgmzlBF6WEsEpKcRLpk3gOz/KbyKk35S5vEdG1KnvsYcS/wKS3Ky1MC3cOJR+r1NM+BYduRVk9f
 td/QYgx8HaQCYyJicMv3gk3auwM63jmsWdPfdZgaaCBT7bNul0h46uVP4kQlVTYZjYLRgQ38=
X-Gm-Gg: AZFdTZeJu+QWZ/qPltAtkSTCOD0VFaEXge4oxIa9qUn4KMkrXDH4zrmfY9ybmgUgz5n
 6ECiX0hKgydDKF48aSYnGlWcP3OC5OZ8D7FDOJX3WT3sNrElb7dWzjKvizYXhjRr1IgfFyIlU7Y
 jjAO5bLoszCSOA6U6kvstglw6bAL04fEXo5G92+ROfBlYHuBuNli0vo6l7IvYVbSsTIbxFMzYpP
 IbDfTM/w/TFbGq2lag0UyGPepOrMOGNcSFHTEviEmzqbZAgu5giMUWiXNqg0yv1Q6HsE6sPMdFE
 empS8QJTuDglcTMIb6TVVPqyYNAdwGUB59K8rZSL4sRjQSQEgxEhAWegwjwg60OyCcmgrCyQKLO
 QwtriKhU3xLRoz0nmH9oJlSemyxxhBElhGAHoYbFvyzXGWv1tnF6OpmizjjE=
X-Received: by 2002:a17:90b:380b:b0:3b0:9fbf:894c with SMTP id
 98e67ed59e1d1-3b8ba810f2dmr3768514a91.17.1797053120087; 
 Fri, 11 Dec 2026 21:25:20 -0800 (PST)
X-Received: by 2002:a17:90b:380b:b0:3b0:9fbf:894c with SMTP id
 98e67ed59e1d1-3b8ba810f2dmr3768505a91.17.1797053119593; 
 Fri, 11 Dec 2026 21:25:19 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d7b7dsm6839613a91.11.2026.12.11.21.25.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 21:25:19 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 10:55:09 +0530
Subject: [PATCH v2 2/2] misc: fastrpc: expose unsigned PD node for
 compute-capable ADSP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-master-v2-2-b839181438ec@oss.qualcomm.com>
References: <20261212-master-v2-0-b839181438ec@oss.qualcomm.com>
In-Reply-To: <20261212-master-v2-0-b839181438ec@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, quic_bkumar@quicinc.com,
 quic_chennak@quicinc.com, dmitry.baryshkov@oss.qualcomm.com,
 dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1cdac0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=D5FXuUI4r6NMu6bcXxIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX8EfSqiJXxC8V
 WxHTY8FbRkeKbOLvAzbLP1z4HRgQVrfs9bdJPQhJd0rh7zkpRy//XRme+8tPIta//31NKvgXcoD
 hfrc6EFuZKEWewrNk3yWc7oVecOdSpqkC4Xs9jANkP48upxPSXop4Qwl1qZVFP17nYkW7qmj5fS
 EWThV2M09JL8am1vMQR/cuyP+iD1MPVC4E/GSM0Su3tn7geY6KtZYrLNMpKC0uRnp8ikPLe+h3G
 s3UOtYIORCkbWO5Md3o42WOeFxktj2QzIDhNwqq0n+fECVLuPhfYSqHA1zwv6q62eFKoSU+ciUV
 cAMOzMMwX1ZeCjaBCuH9nHGghbozyCSJOuh6tsA+kAtJxTCJ5Mhbm+BCbrUc+g2ehGvJWWx+v3v
 ykWEdPiv8QjHuP3xXrqylhsCzwAmXaXY3vCGFb3H2ER/Y/bYggltE7zjNAO8pF1TGN8Fk+RlQs8
 52Gdx1EXyypVpjP9xaw==
X-Proofpoint-GUID: hsG2f1R08aPyFk4sZxZnQclFPDxAeXfe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX+7OEE0Li+lLw
 8PVUY6BicaD4DuZ6TFy5lRaAscOcg7Wfsy/KZD1915pQg4PpQDzuQMH5k+SuDpYmyi2RjwhopGd
 AtqpUqupIq/KsmcNIUHwrt6fgPKmX6M=
X-Proofpoint-ORIG-GUID: hsG2f1R08aPyFk4sZxZnQclFPDxAeXfe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120021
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

ADSP running a compute-capable firmware image needs an additional
unsigned PD device node, same as CDSP/GDSP, instead of only the
signed node it gets today. The probe-time capability query now
caches the DSP's attributes before device nodes are registered, so
fastrpc_register_devices() can check DSP_IMAGE_CONFIG_ATTR_IDX and
fall through to the CDSP/GDSP unsigned+signed registration path when
the queried ADSP reports FASTRPC_DSP_COMPUTE_LITE.

Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 2c662d463..db4da8d95 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -90,6 +90,14 @@
 #define FASTRPC_MAX_DSP_ATTRIBUTES (256)
 #define FASTRPC_MAX_DSP_ATTRIBUTES_LEN (sizeof(u32) * FASTRPC_MAX_DSP_ATTRIBUTES)
 
+/* remote_dsp_attributes[] index reporting the DSP's image configuration */
+#define DSP_IMAGE_CONFIG_ATTR_IDX (14)
+
+/* enum dsp_image_config: values reported at DSP_IMAGE_CONFIG_ATTR_IDX */
+#define FASTRPC_DSP_COMPUTE		(1)
+#define FASTRPC_DSP_COMPUTE_LITE	(2)
+#define FASTRPC_DSP_AUDIO		(3)
+
 /* Retrives number of input buffers from the scalars parameter */
 #define REMOTE_SCALARS_INBUFS(sc)	(((sc) >> 16) & 0x0ff)
 
@@ -2641,8 +2649,17 @@ static int fastrpc_register_devices(struct fastrpc_channel_ctx *cctx,
 				    struct rpmsg_device *rpdev)
 {
 	struct device *rdev = &rpdev->dev;
+	bool compute_capable = false;
 	int err, i;
 
+	/*
+	 * ADSP running a compute-capable firmware image also needs an
+	 * unsigned PD node, same as CDSP/GDSP.
+	 */
+	if (cctx->domain_id == ADSP_DOMAIN_ID && cctx->valid_attributes &&
+	    cctx->dsp_attributes[DSP_IMAGE_CONFIG_ATTR_IDX] == FASTRPC_DSP_COMPUTE_LITE)
+		compute_capable = true;
+
 	/*
 	 * Duplicate the ADSP sessions before any device node is registered
 	 * below: misc_register() lets userspace open() and allocate a
@@ -2667,6 +2684,9 @@ static int fastrpc_register_devices(struct fastrpc_channel_ctx *cctx,
 
 	switch (cctx->domain_id) {
 	case ADSP_DOMAIN_ID:
+		if (compute_capable)
+			goto unsigned_capable;
+		fallthrough;
 	case MDSP_DOMAIN_ID:
 	case SDSP_DOMAIN_ID:
 		/* Unsigned PD offloading is only supported on CDSP and GDSP */
@@ -2677,6 +2697,7 @@ static int fastrpc_register_devices(struct fastrpc_channel_ctx *cctx,
 		break;
 	case CDSP_DOMAIN_ID:
 	case GDSP_DOMAIN_ID:
+unsigned_capable:
 		cctx->unsigned_support = true;
 		/* Create both device nodes so that we can allow both Signed and Unsigned PD */
 		err = fastrpc_device_register(rdev, cctx, true, cctx->domain);

-- 
2.34.1

