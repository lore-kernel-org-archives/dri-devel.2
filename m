Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB11606A33B
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fc3UuMPi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSlug+Nf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D64C10F526;
	Wed, 16 Dec 2026 20:54:13 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 420BD10EEF4
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:53:58 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6j8C3166637
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:53:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pKFTsvw/RvhGYBZhlQkGxQiqbuD4xR24LKtrLeRPn/E=; b=Fc3UuMPiM3VCzQB5
 DxTfb3uxnjMSOKxv0Kz2dhpQEYyBv3QzjOKnrLMy8tLfgyZPecWM/drgh6CMgZHC
 KtbcP4CN9D9wtq2kCR81vJBHCMbEAW2cYSwsVYjUEjhwKCPrys6a9Zur0xP465lC
 nXcWM5uG3dHPJhwU6LKrXfXGx0KUDIIrogr0j7vbVFHFMFlDxgrJk/86eF1U19No
 KhX7ATR5xOYC4p0lMIR/bK46LoT94Xs0GcdYBFH6GlSB4htWmdyRjNkTjNvKVrjg
 U9RABWmIyt246kQm4bV3W2a49zCsGOwu0E6ljI2fLUXUoBqtxlxpUx/dGDxEl/GK
 rtyW2w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0bjj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:53:57 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7dbb4655b2eso469788137.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797454436; x=1798059236;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pKFTsvw/RvhGYBZhlQkGxQiqbuD4xR24LKtrLeRPn/E=;
 b=TSlug+NfFCudjYRWV2w5Yw5a+r78DCa01qOKiR1HCAMIoJeHGqJn8r+9PbiIWi1ROJ
 mbvccisLcJjmpvg88sL7FMstfj1WQBoKLjl2Gwr4IYkKJ3G2TnL7S8JaQnNwiv8qck+n
 +lkry9GySZZ3FBAMw3Lyz7zFTIhYpZlM8am2CEaYmeL5Cp2se15F9N4zsEMbx1P7t8sr
 xHpyLS1Cijfug1mqOzkfZq2MhVzku0GzQ86+yiixE7OUmF7FslEeyAXEyGqzjIbsMiv+
 sLm7bUstLZt3AfxCp97RvUNRWbr41zmVZsgCNDbfROzR2DXlBES+Efx+nvdCJ7K/piWi
 5vlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797454436; x=1798059236;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pKFTsvw/RvhGYBZhlQkGxQiqbuD4xR24LKtrLeRPn/E=;
 b=LtGOvje/ZbQrKGcLbbvugyEFojCDyi4sfZzqbroInqC/6QyfToyAiZB192QEoDWZ0y
 XHexv5rfyjrsfz8poLyhFAhhOuvar+8DNZEnl1iAdM8QmE3tpAZLiuvuOmlOT8OA2VYC
 FrT+d+S6uBetSyrCdQnbGTxgB9EXdw3Y70aLI+F5LQ6NtUAxGNw/x6u4YlqH/PeEqYW6
 IiA4tvrV8xkpNZU3031UJ5g1ylpFM1cSK3TgYJc5R2Gvrl9WuX3Xozqkk0MZX8ub2BeK
 vnWqVvZCfM938JDpTNgSY89tsth6WZPVxUmXZyTdLoxxGg5EdIg+/TX9JRu7kLj+9qSX
 oudA==
X-Forwarded-Encrypted: i=1;
 AL+hErENFaip7vONKlN91P9WUxe2US6QtkMA6j+1JtUZUBmB1cX1NuZ9sjcEFmddFIQt/AOJ3kPVev8bmpM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFEp54gz1jM6G/ItE50X8DGcHPCrKU4u/yEpAWmBGLokt/mffw3
 tbtdDZLN1BvR0rVHOxxzH0AUS8M3TnRTakRHGLOlOKNFQLeqasIAe4YqFg1/BYUwy49280oZKwz
 DfBMQF5CzAJ1MnZIVRhPd8zVGqhQQy3X/vw3G8u2smIPtjhBN8HCrRBVzvEohUZyPFoigjhc=
X-Gm-Gg: AZFdTZeEh49BytZMa2/cR9uf0MGWQrUXH8zHLG6pmYx+KNaJXvCV7PbVG2FwoIa7oo4
 sepBl232LFrwmgpFGnc6OAPy3rXLi6x8CN05lm8rNou6hMS6fpcqB6P26y92A/ETJzuARwPmTjQ
 Vucsebri0oNassiW8WZ8Ys9gzhzsy4634t1kjIlsfEtHqLBW8EErtuaI5SUpPv0752MunvYHD7/
 yRzyjtpkdaH/nzabRrMQw2DITFNu2C7vwCh/0VDgZ6zLq3enUPl68vo8GQ+xillLSsVE2p0RgNe
 xQcWMdIC6IzYcfLntZkZ7uH4d2gim7K+5M4x+5vRpsX+aEnaPZHhurAYtq9WvrVuNiSg5GgYzCo
 ejCVvQxhRKaD2P7rlCiS8lXfEQw99to9wDArZ6GXxEq/H5D2PWf2/xqraE0+ch9cO4U0QKePkr+
 GXdZgdDDK6shKAZVpDXvdZXELASp8P5KRzrOe5BgE9Amq3v7PCz6YBzlilWZMacDorJwy6ePh+V
 LoT8042vvNJLQ==
X-Received: by 2002:a05:6102:2c0b:b0:7db:38e7:a6f2 with SMTP id
 ada2fe7eead31-7dbd205c39cmr1392549137.1.1797454436367; 
 Wed, 16 Dec 2026 12:53:56 -0800 (PST)
X-Received: by 2002:a05:6102:2c0b:b0:7db:38e7:a6f2 with SMTP id
 ada2fe7eead31-7dbd205c39cmr1392544137.1.1797454435879; 
 Wed, 16 Dec 2026 12:53:55 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr.
 [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5ccbf3b0sm7841425f8f.58.2026.12.16.12.53.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:53:55 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:53:35 +0100
Subject: [PATCH 1/4] remoteproc: qcom: Add a helper to get the SSR name of
 a remote processor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-b4-fastrpc-ssr-defer-v1-1-f8c02fdbc0e1@oss.qualcomm.com>
References: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
In-Reply-To: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
To: arnd@arndb.de, gregkh@linuxfoundation.org, andersson@kernel.org,
 ekansh.gupta@oss.qualcomm.com, anandu.e@oss.qualcomm.com,
 srini@kernel.org, jianping.li@oss.qualcomm.com, mathieu.poirier@linaro.org
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 shengchao.guo@oss.qualcomm.com, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3281;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=xp7U1loY/KK6pmFngHnEHo2eUWmCx72cC4sHO3x9y00=;
 b=owEBbQKS/ZANAwAKAfEUCEwIYRERAcsmYgBrIvpb5QPjkiBlKVTR4FpsTg9yfjKE5wTfkhDf4
 aLiZZG94ReJAjMEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCayL6WwAKCRDxFAhMCGER
 EZOgD/0YtFvcX9veVsJTDK79ZCW/Af3l/4aLMBXXwC5xlJwy9JKsSbbk7ktpZqVlrW7qG4YfLq3
 9X2OVDusU6DfmDB8VoYDSQH9u5ZdCBEin3h8t0gWzLwEwlhXCBHtxaXkWoVp5DjAjHn9E5fmylN
 PQ3TFEhu4IPjAHU/2KhQIz3rft45+WfNUM/mn1A5Z2Amu6tQQGMsq4d1FcQcinMeREN6XBjHMlL
 nCw28Hs4V2EQvadYa9Qd1oE2xgjEJRWA2ZdS9rpdVrf2wABqreN3Hm+6rFyPSmN85v7gN4hAY/0
 3ggMnyJXp+fTkdqEUFJDSw+J20Dpc6cw4Nfg6N1rdo87rFbCjcv8g+ZI1PW39GMNCoC79kJ7i3n
 bvbSYbVTZne3BpzRBiTu64aETtp2HFBoYzkRGS6ApsDJipugTyNGyCKMXK0KOvVPBrIX51BKJQF
 EVGfFQjZWgQPWaPdLsav8xtXMeRWPfmqdxeDj1P+N56+KTtOvjcj/nZLDgJg2+j20zqECYX6SOd
 ymj2HC5Exrs4KYnKwNScJfiL40XFSTix2yPppKfgHH6e76YJp0EB6OWbHwszdkmBrNU0UR/qVs9
 CLkE/wiRYEe4IzwnsyjLkbUXCmiB3YCcJrlijmi856LbGYD7DL/SfTWgxyHJYKjZ7ZujRJ6lHLP
 jcnhnx6F/3j0n2Q==
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Proofpoint-ORIG-GUID: Y7pPtUHjfqomF8dlD3np1jlELd76wa_n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX741gC2d3dH/U
 av14Shl+pvAz7WA6N0VchiHCmg2m6xxckvsrFKEmzIy+G99sUv0RvZBr3Rzyi8uVFKBykPhMBoY
 7Q7jrvo3YrTU5fUFbc9cjdgVKh7T4/TNKe2VHomkPYgcx2p8J0cDO1+H35ASbLgyz9Y0mepKx9l
 xTn4GVfoHyAgQjkEHI8FPc4w1aRPuhm0FREd5pZ72um+jyyCNP4BRk+yvOBAZwSg5uMcxYJBX8G
 a5gvB+EU+PxRh/41LJPugdAQYGUJlVpLLBA/3y7GRZGzBdlCgMMlA0u/YfhbuFIXtd38gWfi95u
 HEHuAvnMNwyT4+0Y3DOPrQqbLsWvwRh/3FuuHp4sm7FPCc5sD1QcqnTKZpm7fB7Ce4ftm6GEX1Q
 aCVm/IGNcypdPENlhIj6qbYFYdTHwWa7TaSamkYoNf817F21Ex9FV/P7s0LCzzNsu3d3g0idYKB
 H4QlWBbkGyLhtsLBWqA==
X-Proofpoint-GUID: Y7pPtUHjfqomF8dlD3np1jlELd76wa_n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXwVPvhQbdmgKg
 pbAYB/IHn99K2pNcDqpuqR8BwyA3O8nj+R26HYquFQ50r3eUKMHkbXe71eNK4+iALcof/Pi1XAf
 /KXqzs2vNW35nuzFcrtPMnklWxT4a8s=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b22fa65 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=mpKhjw5kR-zmzE6V:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AzTlluPnwXtcn1ImYSQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083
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

Clients register for the SSR events of a remote processor with
qcom_register_ssr_notifier(), by the SSR name its remoteproc driver
defines. The device tree doesn't carry this name, and the labels it has
for the processor don't match it reliably: e.g. on SC8280XP, the glink
edge of the first NSP is labeled "nsp0" and its FastRPC channel "cdsp",
while its SSR name is "cdsp0"; on Nord, the glink edges of the four CDSPs
are all labeled "cdsp". The current users hardcode the name of the one
processor they care about.

Add qcom_rproc_ssr_name(), which returns the SSR name of the remote
processor that a device is a child of, such as an rpmsg device of its
glink edge, so a driver that serves channels of several remote
processors can find their SSR events.

Cc: stable@vger.kernel.org
Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_common.c      | 28 ++++++++++++++++++++++++++++
 include/linux/remoteproc/qcom_rproc.h |  7 +++++++
 2 files changed, 35 insertions(+)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..5cd4045b3369 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -528,6 +528,34 @@ void qcom_add_ssr_subdev(struct rproc *rproc, struct qcom_rproc_ssr *ssr,
 }
 EXPORT_SYMBOL_GPL(qcom_add_ssr_subdev);
 
+/**
+ * qcom_rproc_ssr_name() - SSR name of the remote processor of a device
+ * @dev:	device below a remoteproc, e.g. an rpmsg device of its glink edge
+ *
+ * The SSR name of a remote processor is defined by its remoteproc driver and
+ * may differ from the names of its other devices, such as its glink edge or
+ * the clients of its channels.
+ *
+ * Return: the name to pass to qcom_register_ssr_notifier() for the SSR events
+ * of the remote processor that @dev is a child of, or NULL if there is none.
+ */
+const char *qcom_rproc_ssr_name(struct device *dev)
+{
+	struct rproc_subdev *subdev;
+	struct rproc *rproc;
+
+	rproc = rproc_get_by_child(dev);
+	if (!rproc)
+		return NULL;
+
+	list_for_each_entry(subdev, &rproc->subdevs, node)
+		if (subdev->prepare == ssr_notify_prepare)
+			return to_ssr_subdev(subdev)->info->name;
+
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(qcom_rproc_ssr_name);
+
 /**
  * qcom_remove_ssr_subdev() - remove subdevice as restart notification source
  * @rproc:	rproc handle
diff --git a/include/linux/remoteproc/qcom_rproc.h b/include/linux/remoteproc/qcom_rproc.h
index 82b211518136..f855d5722551 100644
--- a/include/linux/remoteproc/qcom_rproc.h
+++ b/include/linux/remoteproc/qcom_rproc.h
@@ -1,6 +1,7 @@
 #ifndef __QCOM_RPROC_H__
 #define __QCOM_RPROC_H__
 
+struct device;
 struct notifier_block;
 
 /**
@@ -28,6 +29,7 @@ struct qcom_ssr_notify_data {
 
 void *qcom_register_ssr_notifier(const char *name, struct notifier_block *nb);
 int qcom_unregister_ssr_notifier(void *notify, struct notifier_block *nb);
+const char *qcom_rproc_ssr_name(struct device *dev);
 
 #else
 
@@ -43,6 +45,11 @@ static inline int qcom_unregister_ssr_notifier(void *notify,
 	return 0;
 }
 
+static inline const char *qcom_rproc_ssr_name(struct device *dev)
+{
+	return NULL;
+}
+
 #endif
 
 #endif

-- 
2.53.0

