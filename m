Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88C1606A68E
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZ29Yl3Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9JrHnUY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12DFA10E99E;
	Mon, 28 Dec 2026 05:39:49 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C40D910E99E
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:39:37 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3pGFg106519
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:39:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=; b=YZ29Yl3QC8DqfWmV
 gMPSuA0VeUQSGQeeRMjppl9O7Fgu66LurI73fWr8PBOjRxkeWhfZXECeFyZXLGov
 WzxzGXa5U4J9f0C3yu1KmeM+LMxtvT2BexzCRqcphtMmGXioYCiioR/LUCiLFLtq
 fPT/A7G9XhLE85zjVzhNxWuI8H1P1ItTeu9JYUpN1Y5ofjxduXCGrPpS7RmxicWU
 uiBSoBMwHQTp8J6ctWVC9V1EX2vyxdrQi3Zc5tX4p6JeGVuXWPWOuc9YHP7Kw8am
 8yCMxLH8IcQgKWfTrl5xH5prOw5Gr24qfJk46TaqpUsOhK+zrjKEHx2LDB3YM3BQ
 oLGUVQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp49h8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:39:36 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3bc4d101c94so1211468a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436376; x=1799041176;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=;
 b=d9JrHnUYYSwAaCqwr5qJ4nrDRfZv3YVqLuvIXQSqJZOxjZgTwH/sxa0xz5hMuGWICS
 xzbvgw9DhLfGhiJNKtDZTVb3fsJTJ7+zoQHAA3HIp3EDH1xV+GbsZt6Gfu8NUknKD+9E
 TLKnwH/Fg0gWw9e6+rJHGwQfO+xdDnTOx2cULpWatPYf9k+EkGk4F2EbM0YqP0eZGVT7
 /LApkHk88M3EmXK5T/Jwy+3XlLdxYlRv7kBzNCzlSGXsgO6H+D9Ipf8EIPP8pq6B+aRf
 +DKLFZh1WO9ilo7p7ZNW+MtDphBzF7V6AqN2h4lB5G07zcJoonqbcNNm1iQI3tONPZpt
 GLGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436376; x=1799041176;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=;
 b=UBJiloBCKAFAkdu1MBoh/JuvijL1onkAu8adI/aVbGg6DzPtgfLNo8g4QIvc+5TTy6
 /yuuxtrPVLjcQw6Uu+7nyc0Tw8sV2z0XidP1+pedc/tHbTzQXhRQ6r/BVk2ykt+1ec/n
 vmInTmc5hcqsQEh7B6c4bemP+X5QO94oSMYWvL945y93xJ5xeK9cYwklB46C0BtHZajU
 1AFjXXY123m2GDfruAaAp2cYtt+BFs1To0zvDghllcltvXKmeESmOYgscOf2okFNlICP
 QH94X5PhfrJaDy2Q63smRirpOTh/yuOiLxZO3vUlWGumcJcAq7NSU2snPv5M7GU5ThBu
 1+pQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGAk54snGenrz3Dpch2RG8u0/KS00RXdIn31jVBC7QoJuMb/Bl+SZFQ/RPG2ZZhJLSMFL0aisLXwpw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhj0JhlrzZbjpw1V89ycU8kugbJzL4SAH6qH8uqQ3jKDOubHAR
 lGIFEU+5dSBEgT9FvZhhJn4oiQcZkVx1eLDCE5vMVq0rk/UVSd9s7Uz0jU658R0XyBJsvTXjkXO
 G+NtNhVzUpSmIhtsKh8yAloEPgPeQGIwzatlGdNXJbXNQRdQb4rq1VmisngIFuDt5sshENQQ=
X-Gm-Gg: AZFdTZcfQgakBU2TuZ74kiz4m0M3JQt6XARJOasAX+/FvDD2Q3aU8ziwkXoAlaSdtMH
 dHeI+M14+A/qmW2ymnu43cdWaxZB1N3wo7M1yjWi3KPlPCeH3awo4jkRSgHMhJ8XGgG1TTnwslv
 1HRo/xDMtc4UlaGWx/Nr7PiI8Xj0pR1cCoy5fPs3n1w1u9DNMq1sv6+fIM+nZEFzU9Y63w3de46
 fx6AcqFbJ0f2bZO8ARWa5ZVIunq2DcmXm62Nu6sJxSgZ8w88BxTK2OWEcJ6FLLKh1Uy1ghyjmqu
 XTCRNkXIeWO8Qc6/qKREV/5zakU7IW/yXuVUfn0XA7vuDu8mJjoe/KtQMd4K1qYFCIwGGs9ljBe
 MLqJqIC6NlI499GRLt3GYOHhApLR4mSQa/fuTdzrY4qwUuV0VXR6OpvWXw8dqhzoxO92npyx2LL
 RzLLFf6wf+x0Tekds=
X-Received: by 2002:a17:90b:384a:b0:3bc:7325:1d9b with SMTP id
 98e67ed59e1d1-3bc73251e81mr3190526a91.20.1798436375701; 
 Sun, 27 Dec 2026 21:39:35 -0800 (PST)
X-Received: by 2002:a17:90b:384a:b0:3bc:7325:1d9b with SMTP id
 98e67ed59e1d1-3bc73251e81mr3190465a91.20.1798436374783; 
 Sun, 27 Dec 2026 21:39:34 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.39.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:39:34 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:55 +0530
Subject: [PATCH v5 24/26] accel/qda: Add legacy shim support for DSP
 capability query
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-24-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumits@kernel.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
 Chenna Kesava Raju <chennak@qti.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
 andersson@kernel.org, rob.clark@oss.qualcomm.com,
 lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
 sandheep@qti.qualcomm.com, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Daniel Pereira <danielmaraboo@gmail.com>,
 Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Bharath Kumar <quic_bkumar@quicinc.com>,
 Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436113; l=4483;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=UxFM9bZhoRpf44xSdHRlnsEy7C7mErND8gmQe07zzBg=;
 b=qlDarN4BChmPLzA50hoWukLw/iBEUNJGYyboAax4EUiNM8uam9QDM3Daps+SJS93NVB3xUl1j
 iCVxmNdxuJOATTWt2Ft9P0wii3Wx0ZKPx2KdXJClBFk+QgeN3jPzIGX
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: q6-N7HhAYiSFlALuRTR661JFVI5zpWE6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX3k6lDZ0H/ntO
 itI+bwnN4Uq+/KMdcgnnL4gcHLSvmp5KBnwiNZ0em4II2/545qN9893AdaHoz9/Nkyd7r/hbjAe
 nuc7xfJaBAierdZk4vr2anbu+oJq4V2Uy5dzsMm7K6SB67bMKJK44vYCul/fXo3EaEHaxi0vkO6
 fcwIE4M5ABbg9aO/2eLdA4AV9ez+2dtk+nbWHsfs6kqo5lY3WHWzUZXwN41qzdEUk3eXeKcw4xS
 Z16ml2NtDK8U4oRkNOxJz8UozLB2bzoUCR4EU4oXLL+CiL5neXUvcyRjAEiq5WzlT6QurcIb3E3
 vUSrGBcxyDfJdSnk64e27/8WqHW5WEHyZKDBu7Q9chvJFHR2iUFMK2Mvwr9ESQY67HbeXLPEPPd
 0mEIb3UmxjitQvDsf1d6valjQ9/pKIY+AYgAi+/q7lfYSnX44+k1/A/cV4WxpD+IS7l5T5eYXfL
 NoWyer0pKoY3tnMGNhQ==
X-Proofpoint-GUID: q6-N7HhAYiSFlALuRTR661JFVI5zpWE6
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b31f618 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=U4yWcFW1HpRfxSaVVWsA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX85cZ+ash2IaM
 qmpj4MMeV6S2k+yDhvzh5r9ESCyi4VlxXues2uSfRbnA9QDZQb/q7BIKDnDpMG+FFQThqm7ehMf
 xIM9paZy9G23Kww536Hl2DZ0rwdfgIk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wire FASTRPC_IOCTL_GET_DSP_INFO into the legacy FastRPC compatibility
shim on top of qda_get_dsp_capability(), so existing user space can
query DSP capabilities through the /dev/fastrpc-* interface exactly as
it could with the driver this one replaces.

The shim does not query the DSP itself. It calls the same core helper
the native DRM_IOCTL_QDA_QUERY path uses, so both interfaces share one
device-wide cache, one bound on the attribute index and one translation
of the DSP's "unsupported" status: a capability fetched through either
interface answers the other without a second round trip to the DSP. The
shim's only work is translating between the legacy
fastrpc_ioctl_capability layout and that call.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_fastrpc_shim.c | 27 +++++++++++++++++++++++++++
 drivers/accel/qda/qda_legacy_ops.c   |  6 ++++++
 drivers/accel/qda/qda_legacy_ops.h   |  6 ++++++
 3 files changed, 39 insertions(+)

diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda_fastrpc_shim.c
index 9c2fd9722fa9..23587fc9cc8a 100644
--- a/drivers/accel/qda/qda_fastrpc_shim.c
+++ b/drivers/accel/qda/qda_fastrpc_shim.c
@@ -515,6 +515,31 @@ static long qda_shim_mem_unmap(struct qda_shim_file *sf, void __user *argp)
 	return 0;
 }
 
+/*
+ * args.unused named a domain in the driver this replaces, which stopped
+ * checking it once the field was deprecated. It is ignored here too: a node
+ * serves one DSP, so the field cannot select anything, and callers that still
+ * fill it in must keep working. attribute_id is left to the driver, which owns
+ * the range.
+ */
+static long qda_shim_get_dsp_info(struct qda_shim_file *sf, void __user *argp)
+{
+	struct fastrpc_ioctl_capability args;
+	int err;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	err = qda_legacy_ops_table.get_dsp_info(sf->session, args.attribute_id, &args.capability);
+	if (err)
+		return err;
+
+	if (copy_to_user(argp, &args, sizeof(args)))
+		return -EFAULT;
+
+	return 0;
+}
+
 static long qda_shim_invoke(struct qda_shim_file *sf, void __user *argp)
 {
 	struct qda_legacy_invoke_arg *largs;
@@ -602,6 +627,8 @@ static long qda_shim_dispatch(struct qda_shim_file *sf, unsigned int cmd, void _
 		return qda_shim_mem_unmap(sf, argp);
 	case FASTRPC_IOCTL_INVOKE:
 		return qda_shim_invoke(sf, argp);
+	case FASTRPC_IOCTL_GET_DSP_INFO:
+		return qda_shim_get_dsp_info(sf, argp);
 	default:
 		/*
 		 * Includes FASTRPC_IOCTL_FREE_DMA_BUFF, which the driver this
diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_legacy_ops.c
index 7865f16dfc50..f4b68e0954c9 100644
--- a/drivers/accel/qda/qda_legacy_ops.c
+++ b/drivers/accel/qda/qda_legacy_ops.c
@@ -192,6 +192,11 @@ static int legacy_invoke(struct qda_session *session, u32 handle, u32 sc,
 	return qda_fastrpc_invoke_legacy(session->qda_dev, session, handle, sc, args);
 }
 
+static int legacy_get_dsp_info(struct qda_session *session, u32 attribute_id, u32 *capability)
+{
+	return qda_get_dsp_capability(session->qda_dev, session, attribute_id, capability);
+}
+
 const struct qda_legacy_ops qda_legacy_ops_table = {
 	.session_create = legacy_session_create,
 	.session_destroy = legacy_session_destroy,
@@ -205,5 +210,6 @@ const struct qda_legacy_ops qda_legacy_ops_table = {
 	.alloc_dmabuf = legacy_alloc_dmabuf,
 	.import_dmabuf = legacy_import_dmabuf,
 	.invoke = legacy_invoke,
+	.get_dsp_info = legacy_get_dsp_info,
 };
 EXPORT_SYMBOL_FOR_MODULES(qda_legacy_ops_table, "qda_fastrpc_shim");
diff --git a/drivers/accel/qda/qda_legacy_ops.h b/drivers/accel/qda/qda_legacy_ops.h
index 8235944dd35b..468d827e452b 100644
--- a/drivers/accel/qda/qda_legacy_ops.h
+++ b/drivers/accel/qda/qda_legacy_ops.h
@@ -69,6 +69,12 @@ struct qda_legacy_ops {
 	/** @invoke: Run a method on the DSP; takes ownership of each @args[i].obj */
 	int (*invoke)(struct qda_session *session, u32 handle, u32 sc,
 		      struct qda_legacy_invoke_arg *args);
+	/**
+	 * @get_dsp_info: Read one DSP capability attribute. The driver bounds
+	 * @attribute_id, so the caller does not. @session only names the DSP:
+	 * the attributes describe the device, not the session.
+	 */
+	int (*get_dsp_info)(struct qda_session *session, u32 attribute_id, u32 *capability);
 };
 
 extern const struct qda_legacy_ops qda_legacy_ops_table;

-- 
2.34.1

