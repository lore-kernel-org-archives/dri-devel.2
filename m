Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27434606A691
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JSuLJNj0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BVt5R6Cz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 932211129B9;
	Thu, 10 Dec 2026 10:10:20 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 748EA1129B9
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:10:08 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA7SGOw3900706
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 G3cLHT+6h8WvRYG6sA0G8f1rk3L0oaE4mVY2s0Vwmgg=; b=JSuLJNj0rGwYCWJm
 0gtqKSEifjeumFnzczM5lmFVrJ1H5v6h+B81JZqC2n0fhyUFWatb/IE/WvRwWzpn
 MDHOplXB1LOTJIEMERTVJaz4uDb/DHlMReWrzzwuIBPV2URc/zb09UEEU2O0zBNz
 q20NzV+NdQD9gqzAHLQzN+JlkdSVqSgISn3fgN916nqHNXLBYW31q2W1BLD29AyH
 cB9n6S+kyq3Ijt5nlnXyHGZgnBRTkIbggQVolv1Qhcj0mJCGx39foYk1vwc5gnNa
 WIT8Hj/5XV3iUqXYzSCqgsH2DRYLs5M7x7ZNYUIHMuHahmO7zSworfn2CmM5lWpq
 UVze1A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgmar-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:10:07 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b456fee3b2so1854175a91.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796897406; x=1797502206;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G3cLHT+6h8WvRYG6sA0G8f1rk3L0oaE4mVY2s0Vwmgg=;
 b=BVt5R6Cz2iDcI1sfv8kPGRAbF/I9RsMTQpyIFt3WiBy4EaPQ9gSyRH73AbVWBvbF4k
 03IHFZVZy0anqDNxbJnyvlNzirI+Q2kRsTmKkz6nxS/oq+M1TCuH9HUpRSTFgNDnWmtB
 dqrlzTVt3sq5kJS43pLsyIRgHlKY8yAGmSo92HW4VWFI/zng3P8jxlO7Vu0wouMioFjq
 OB9aq25xHIPDrjS4ng06wCfZCIKPOpFTBdU7NZzB1TRCkuclS7tUqJWztx9yao2A81MG
 tvzTBlh7IEFFratIlmdKfSBOenQHNiG4cRAN6oZYJCevKVkfs886YDC9Yzt02o0BBwUf
 Gzsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796897406; x=1797502206;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=G3cLHT+6h8WvRYG6sA0G8f1rk3L0oaE4mVY2s0Vwmgg=;
 b=rgmxob7KN/CrasTs6J0ew700oTSoNsaFnvoDIcVMAkHIdBZzdxh46LQkGZmusPsuKP
 ZiHbK0bxnO/X5XFr6MKhn87zMR+aYlZn+ve3xd6+FqMxbrzWRNYx0gQFCVgdBOKGVx+I
 bX7it2Raghb869pHYRjW3BfZx7PdP/ZojKI7LbyN2q4Ci1HIsUvydNrVnJzXgyUuE2hB
 j7LvX+Hh3Fq1WTsfA4uKyaQbmXj++RARW4e5Ux1dizuC+3NENUFTUcA9EKYioQUmLfXd
 yhhs/8amofMKyO7d5MhLNqCAhOMjSCjlRniWVBCqv1Cb6BQX2nXiCdHlESoFmrUmJOcO
 hMvg==
X-Forwarded-Encrypted: i=1;
 AL+hErEEMxwGfTin2BV1gGnukck99QsQk0YaB1O5Guzw3FTq/Qx1GSOj96itChs29GtnMDXX500k5dX5U6w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEveyTynq1PnOgkb+zqFgVQ96qqaKceCU9IkI8gnVLVfc5pv07y
 iQf7BktSoiAijhH1gLOD3VFCrlDDuotoQfZ42m/AxA8V9aJHI1dUPLubvazjN4vRxLUel0fMlEd
 JPTJSSIJp4rnBK+y6bsSN5+DB9ZwV3NC8LqrdAIdmdl8xFxTKvGacV3pcfMDKEi6NwKg9/jQF71
 mfGDg=
X-Gm-Gg: AZFdTZdiX/I+nO4RvYtkxMsqKrEVJebBThPanSV9zzd95ipF+aTeB8RgsPaJgibFrV1
 3049Sndskyfml9PaAuTsyMCcklrigqcrh67kSeCXKmeZxu5boyxaICnNQ9wLhTsm6HxTgaUzNyi
 k+g4+De2GJ3bu0KJPlm406D6YngFB68RTyjcxzPfBNCCXxCwH3m01DJkB1qWMuAdxzTwbiGHNCp
 epqrfsNkm9OjbWAG5b4NA1Sqf6a79O1sT23CnQQp47pxvOuJzM2j9Bu4oivPwa9sWzuWTFPe3ZH
 7Xewpuntwlq2vXR08jqUJDDa2tprrkdRjPGfveLAPMnF/LZnZeEYs4R3jrV/tYZGPWJ3yggTpf1
 HcsFs0TlTfYr+Fy/60P7GEDJ8pd8yDCSXmmbckjFAd0KY+wOyaDTtgG1fCJ8=
X-Received: by 2002:a17:90b:2b4b:b0:3a4:ba6e:65c9 with SMTP id
 98e67ed59e1d1-3b86f7321d9mr5059928a91.59.1796897405953; 
 Thu, 10 Dec 2026 02:10:05 -0800 (PST)
X-Received: by 2002:a17:90b:2b4b:b0:3a4:ba6e:65c9 with SMTP id
 98e67ed59e1d1-3b86f7321d9mr5059888a91.59.1796897405306; 
 Thu, 10 Dec 2026 02:10:05 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d398a1bsm3382830a91.8.2026.12.10.02.10.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:10:05 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:39:55 +0530
Subject: [PATCH 2/2] misc: fastrpc: add multi-domain context manage ioctl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-2-6f6e56bac731@oss.qualcomm.com>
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
X-Proofpoint-GUID: uyaFsLmF9R5r8E7xfHqT6kzAjawbyDO6
X-Proofpoint-ORIG-GUID: uyaFsLmF9R5r8E7xfHqT6kzAjawbyDO6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfX3MkuN2OfHf4j
 ljg2oqf+4zhAr2YzWx/kA57Lm4sU5R+mDqt2zd+lJ/TsgHFMTcmvL/zirAT/MIkUoaWY9awZIcd
 4R/uJAwDTomlcLa+d21meEA4jS6k7P0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfXxaKQd2nRBWF0
 //3sarCWhZSnRIkmYIBx0bxncon3WKNdQ1r4ET2x9qsKHU7bD1hhKRZNYnqlHmiS7e7w57JrUbl
 k7+nqFPy461qIl/oNLcqvEfkWPU3fCSBU3Iu58Aohlfsr/XoXw0k8tfENfZAy3BgCS4iyd+Kcm1
 bM/z6Vhvb+Yg1+70V/DZOYNf0qf4Mjtk6BlAXk0QCmMrqufFIjSk/HUK2EE/R1OM4AVVzaLPvhx
 9H0RDR+UfqH/JAzGYclTuNsDIALiVqrBdoJruZO4FfCf6Mib7zl6+Jq/I6f0fheRZGL4Jyz9T3f
 /yULZmWDqjA7ZBLs2ane8nuvH9DTmKvVhMN736YAFTw6FkEDc1VT3IYXUSzoHUsVkgzXqOGRiNM
 /xRTORgpWz4Ypss/gVnQZsUZHR3OWRZi86xKEoqjliaxc+kavCFpO/ygl0ZBu0tbCbKy0WoQRJU
 sadcQL79jT+RBvfeQjg==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a7a7f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=SGtYIB20NsgUKAtqBWEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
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

Qualcomm boards with multiple NSP cores have a multicast widget: fabric
hardware that lets one DSP's write be replicated directly into the local
memory of several peer NSPs without going back through the CPU. That
lets an inference graph that has been split across NSPs exchange data
between the pieces running on different cores without round-tripping
through HLOS for every hop, which is what makes running the split
pieces in parallel worthwhile in the first place.

The widget's resources, such as its multicast id slots and the local
memory they map to, are shared hardware, so before any NSP configures
its side of the widget, every NSP's resource manager has to agree on
who else is in the group and a single id shared by all of them (the
multi-domain context id) that ties their individual setup/teardown
calls together as one job. That means each DSP in the group has to be
told who its peers are: the resource manager registers the whole group
as one multi-core client, keyed on the context id, and needs the
identity (instance id, physical id, client id) of every session in the
group, not just its own, to do that. The instance id tells apart which
hardware instance of a DSP type a session is running on and is the
value the resource manager actually keys registration on; the physical
id is only used by the DSP to tell a same-DSP group apart from a
cross-DSP group, and is never itself handed to the resource manager.

Add FASTRPC_IOCTL_MDCTX_MANAGE, a single ioctl whose "req" field selects
FASTRPC_MDCTX_SETUP (create) or FASTRPC_MDCTX_REMOVE (destroy). On setup
the caller passes the fastrpc device fds of the sessions to group;
holding an open fd on a session is already this driver's existing
access-control model for that session, so it doubles as the capability
to add it to the group here. The kernel builds the peer-info list
itself, looking up each session's instance id, physical id (see the
previous commit) and client id from the fd rather than accepting them as
ioctl arguments, so a caller can only ever describe sessions it
genuinely holds open and cannot assert the identity of a session on
someone else's behalf.

The context id is handed out from a single system-wide allocator, since
the same id is registered with the resource manager on every DSP the
group spans. The context object lives on the fd that created it and is
torn down on an explicit remove or when that fd is closed, so a crashed
or killed client can't leak its registration. Deregistration from each
DSP is attempted on every member regardless of earlier failures, so a
failure deregistering one member doesn't stop deregistration being
attempted on the rest.

Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c      | 381 +++++++++++++++++++++++++++++++++++++++++++-
 include/uapi/misc/fastrpc.h |  22 +++
 2 files changed, 400 insertions(+), 3 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index b5acc37c83..8a44882d35 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -7,6 +7,7 @@
 #include <linux/dma-buf.h>
 #include <linux/dma-mapping.h>
 #include <linux/dma-resv.h>
+#include <linux/file.h>
 #include <linux/idr.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
@@ -128,6 +129,7 @@
 #define FASTRPC_RMID_INIT_CREATE_STATIC	8
 #define FASTRPC_RMID_INIT_MEM_MAP      10
 #define FASTRPC_RMID_INIT_MEM_UNMAP    11
+#define FASTRPC_RMID_INIT_MDCTX_MANAGE 12
 
 /* Protection Domain(PD) ids */
 #define ROOT_PD		(0)
@@ -357,6 +359,8 @@ struct fastrpc_user {
 	struct list_head pending;
 	struct list_head interrupted;
 	struct list_head mmaps;
+	/* Multi-domain contexts created through this fd */
+	struct list_head mdctxs;
 
 	struct fastrpc_channel_ctx *cctx;
 	struct fastrpc_session_ctx *sctx;
@@ -375,6 +379,38 @@ struct fastrpc_user {
 	struct kref refcount;
 };
 
+/* Multi-domain context ids: allocated in [1, FASTRPC_MDCTX_ID_MAX) to match the DSP */
+#define FASTRPC_MDCTX_ID_MAX		(1 << 10)
+/*
+ * Upper bound on members of one context: at most every domain contributing a
+ * full session table. Used as a host-side sanity cap on the ioctl input.
+ */
+#define FASTRPC_MDCTX_MAX_MEMBERS	((GDSP_DOMAIN_ID + 1) * FASTRPC_MAX_SESSIONS)
+/*
+ * A multi-domain context: the kernel-allocated id and the per-session peer
+ * info registered with each DSP. Lives on the owning fd's mdctxs list and
+ * pins each member fd so it survives the client closing it.
+ */
+struct fastrpc_mdctx {
+	struct list_head node;
+	u64 ctx;
+	u32 num_members;
+	bool single_domain;	/* all members on one domain (vs one each) */
+	struct fastrpc_user *owner;	/* fd that owns the context (not pinned) */
+	struct file **files;	/* pinned member fds, or NULL for the owner */
+	u32 *instance_ids;
+	u32 *phys_ids;
+	s32 *client_ids;
+};
+
+static DEFINE_IDA(fastrpc_mdctx_ida);
+
+/* Scale factor the DSP firmware uses to combine a dsp_type and instance_id into one phys_id */
+#define FASTRPC_UNIQUE_ID_CONST	1000
+
+static u32 fastrpc_get_dsp_type(const char *domain);
+static int fastrpc_mdctx_destroy(struct fastrpc_mdctx *mdctx);
+
 /* Extract SMMU PA from consolidated IOVA */
 static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cctx, dma_addr_t iova)
 {
@@ -1863,6 +1899,21 @@ static int fastrpc_device_release(struct inode *inode, struct file *file)
 	}
 	spin_unlock(&fl->lock);
 
+	/* Tear down any multi-domain contexts this fd still owns. */
+	do {
+		struct fastrpc_mdctx *mdctx;
+
+		spin_lock(&fl->lock);
+		mdctx = list_first_entry_or_null(&fl->mdctxs,
+						 struct fastrpc_mdctx, node);
+		if (mdctx)
+			list_del(&mdctx->node);
+		spin_unlock(&fl->lock);
+		if (!mdctx)
+			break;
+		fastrpc_mdctx_destroy(mdctx);
+	} while (1);
+
 	fastrpc_session_free(cctx, fl->sctx);
 	file->private_data = NULL;
 	/* Release the reference taken in fastrpc_device_open */
@@ -1896,6 +1947,7 @@ static int fastrpc_device_open(struct inode *inode, struct file *filp)
 	INIT_LIST_HEAD(&fl->maps);
 	INIT_LIST_HEAD(&fl->mmaps);
 	INIT_LIST_HEAD(&fl->user);
+	INIT_LIST_HEAD(&fl->mdctxs);
 	fl->cctx = cctx;
 	fl->is_secure_dev = fdevice->secure;
 
@@ -2405,6 +2457,8 @@ static int fastrpc_req_mem_map(struct fastrpc_user *fl, char __user *argp)
 	return err;
 }
 
+static int fastrpc_mdctx_manage(struct fastrpc_user *fl, char __user *argp);
+
 static long fastrpc_device_ioctl(struct file *file, unsigned int cmd,
 				 unsigned long arg)
 {
@@ -2449,6 +2503,9 @@ static long fastrpc_device_ioctl(struct file *file, unsigned int cmd,
 	case FASTRPC_IOCTL_GET_DSP_INFO:
 		err = fastrpc_get_dsp_info(fl, argp);
 		break;
+	case FASTRPC_IOCTL_MDCTX_MANAGE:
+		err = fastrpc_mdctx_manage(fl, argp);
+		break;
 	default:
 		err = -ENOTTY;
 		break;
@@ -2464,6 +2521,327 @@ static const struct file_operations fastrpc_fops = {
 	.compat_ioctl = fastrpc_device_ioctl,
 };
 
+/*
+ * Register or deregister a multi-domain context on one DSP. The context id and
+ * the peer info (instance, physical and client ids of every session in the
+ * context) are handed to the root PD, which registers them with the secure
+ * resource manager. Sent on the member's own session @fl (the caller holds
+ * its fd).
+ */
+static int fastrpc_mdctx_rpc(struct fastrpc_user *fl, u32 req, u64 ctx,
+			     u32 id, u32 *instance_ids, u32 *phys_ids,
+			     s32 *client_ids, u32 num)
+{
+	struct fastrpc_invoke_args args[5] = { 0 };
+	struct {
+		u32 req;
+		u32 pad;
+		u64 ctx;
+		u32 id;
+		u32 num_domains;
+		u32 num_phy_ids;
+		u32 num_tgids;
+		u32 rsvd_len;
+	} inargs = { 0 };
+
+	inargs.req = req;
+	inargs.ctx = ctx;
+	inargs.id = id;
+	inargs.num_domains = num;
+	inargs.num_phy_ids = num;
+	inargs.num_tgids = num;
+
+	args[0].ptr = (u64)(uintptr_t)&inargs;
+	args[0].length = sizeof(inargs);
+	args[0].fd = -1;
+	args[1].ptr = (u64)(uintptr_t)instance_ids;
+	args[1].length = num * sizeof(*instance_ids);
+	args[1].fd = -1;
+	args[2].ptr = (u64)(uintptr_t)phys_ids;
+	args[2].length = num * sizeof(*phys_ids);
+	args[2].fd = -1;
+	args[3].ptr = (u64)(uintptr_t)client_ids;
+	args[3].length = num * sizeof(*client_ids);
+	args[3].fd = -1;
+	/* args[4]: reserved empty scalar the DSP mdctx ABI expects */
+	args[4].fd = -1;
+
+	return fastrpc_internal_invoke(fl, true, FASTRPC_INIT_HANDLE,
+			FASTRPC_SCALARS(FASTRPC_RMID_INIT_MDCTX_MANAGE, 5, 0),
+			args);
+}
+
+/*
+ * Session a member drives its RPC on. Non-owner members are pinned via their
+ * file; the owner is used directly (never pinned, else its own release -- which
+ * is what tears the context down -- could never run).
+ */
+static struct fastrpc_user *fastrpc_mdctx_member_fl(struct fastrpc_mdctx *mdctx,
+						    u32 i)
+{
+	return mdctx->files[i] ? mdctx->files[i]->private_data : mdctx->owner;
+}
+
+static struct fastrpc_channel_ctx *fastrpc_mdctx_member_cctx(struct fastrpc_mdctx *mdctx,
+							     u32 i)
+{
+	return fastrpc_mdctx_member_fl(mdctx, i)->cctx;
+}
+
+static void fastrpc_mdctx_free(struct fastrpc_mdctx *mdctx)
+{
+	u32 i;
+
+	if (mdctx->files) {
+		for (i = 0; i < mdctx->num_members; i++)
+			if (mdctx->files[i])
+				fput(mdctx->files[i]);
+	}
+	kfree(mdctx->files);
+	kfree(mdctx->instance_ids);
+	kfree(mdctx->phys_ids);
+	kfree(mdctx->client_ids);
+	kfree(mdctx);
+}
+
+/*
+ * Deregister from every DSP and free. Deregistration is best effort so a DSP
+ * stuck in SSR cannot block teardown; the first error seen is returned.
+ */
+static int fastrpc_mdctx_destroy(struct fastrpc_mdctx *mdctx)
+{
+	int err = 0, ret;
+	u32 i;
+
+	for (i = 0; i < mdctx->num_members; i++) {
+		ret = fastrpc_mdctx_rpc(fastrpc_mdctx_member_fl(mdctx, i),
+					FASTRPC_MDCTX_REMOVE, mdctx->ctx, i,
+					mdctx->instance_ids, mdctx->phys_ids,
+					mdctx->client_ids, mdctx->num_members);
+		if (ret && !err)
+			err = ret;
+		if (mdctx->single_domain)
+			break;
+	}
+
+	ida_free(&fastrpc_mdctx_ida, (unsigned int)mdctx->ctx);
+	fastrpc_mdctx_free(mdctx);
+	return err;
+}
+
+static int fastrpc_create_context(struct fastrpc_user *fl,
+				  struct fastrpc_ioctl_mdctx_manage *manage)
+{
+	struct fastrpc_mdctx *mdctx;
+	s32 *fds;
+	u32 i, num;
+	int err, id, registered = 0;
+
+	/*
+	 * Each member is a distinct session; the most a context can group is
+	 * every domain contributing a full session table. Bound the count by
+	 * that to cap the array allocations below, without a magic maximum.
+	 */
+	if (!manage->num_client_fds || manage->num_client_fds > FASTRPC_MDCTX_MAX_MEMBERS)
+		return -EINVAL;
+	num = manage->num_client_fds;
+
+	fds = kmalloc_array(num, sizeof(*fds), GFP_KERNEL);
+	if (!fds)
+		return -ENOMEM;
+	if (copy_from_user(fds, u64_to_user_ptr(manage->client_fds),
+			   num * sizeof(*fds))) {
+		kfree(fds);
+		return -EFAULT;
+	}
+
+	mdctx = kzalloc(sizeof(*mdctx), GFP_KERNEL);
+	if (!mdctx) {
+		kfree(fds);
+		return -ENOMEM;
+	}
+	mdctx->num_members = num;
+	mdctx->owner = fl;
+	mdctx->files = kcalloc(num, sizeof(*mdctx->files), GFP_KERNEL);
+	mdctx->instance_ids = kcalloc(num, sizeof(*mdctx->instance_ids), GFP_KERNEL);
+	mdctx->phys_ids = kcalloc(num, sizeof(*mdctx->phys_ids), GFP_KERNEL);
+	mdctx->client_ids = kcalloc(num, sizeof(*mdctx->client_ids), GFP_KERNEL);
+	if (!mdctx->files || !mdctx->instance_ids || !mdctx->phys_ids ||
+	    !mdctx->client_ids) {
+		err = -ENOMEM;
+		goto err_free;
+	}
+
+	/*
+	 * Resolve each session fd; fd ownership is the capability to group it.
+	 * Keep a reference on each file for the context's lifetime: its session
+	 * carries the registration RPC now and the deregistration at teardown.
+	 */
+	for (i = 0; i < num; i++) {
+		struct file *file = fget(fds[i]);
+		struct fastrpc_user *mfl;
+
+		if (!file) {
+			err = -EBADF;
+			goto err_free;
+		}
+		if (file->f_op != &fastrpc_fops) {
+			fput(file);
+			err = -EINVAL;
+			goto err_free;
+		}
+		mfl = file->private_data;
+		if (mfl->cctx->phys_id < FASTRPC_UNIQUE_ID_CONST) {
+			/* Domain has no DSP type the resource manager knows */
+			fput(file);
+			err = -EINVAL;
+			goto err_free;
+		}
+		mdctx->instance_ids[i] = mfl->cctx->instance_id;
+		mdctx->phys_ids[i] = mfl->cctx->phys_id;
+		mdctx->client_ids[i] = mfl->client_id;
+		/*
+		 * Pin every member except the owning fd. Pinning the owner would
+		 * keep its refcount above zero, so its release -- which drains and
+		 * tears this context down -- could never run, leaking the context.
+		 * The owner stays live on its own while the context is operated on.
+		 */
+		if (mfl == fl)
+			fput(file);
+		else
+			mdctx->files[i] = file;
+	}
+
+	/*
+	 * A context groups either several sessions on one domain or one session
+	 * on each of several distinct domains, never a mix: the DSP resource
+	 * manager tells the two apart by comparing the first two members, so
+	 * reject anything else here rather than let it misregister.
+	 */
+	mdctx->single_domain = true;
+	for (i = 1; i < num; i++)
+		if (fastrpc_mdctx_member_cctx(mdctx, i) !=
+		    fastrpc_mdctx_member_cctx(mdctx, 0))
+			mdctx->single_domain = false;
+	if (!mdctx->single_domain) {
+		u32 j;
+
+		for (i = 0; i < num; i++)
+			for (j = i + 1; j < num; j++)
+				if (fastrpc_mdctx_member_cctx(mdctx, i) ==
+				    fastrpc_mdctx_member_cctx(mdctx, j)) {
+					err = -EINVAL;
+					goto err_free;
+				}
+	}
+
+	id = ida_alloc_range(&fastrpc_mdctx_ida, 1, FASTRPC_MDCTX_ID_MAX - 1,
+			     GFP_KERNEL);
+	if (id < 0) {
+		err = id;
+		goto err_free;
+	}
+	mdctx->ctx = id;
+
+	/*
+	 * Register once per DSP. For a single-domain context every member is on
+	 * the same DSP, which would reject a second register for the same id, so
+	 * one call carries the whole peer list.
+	 */
+	for (i = 0; i < num; i++) {
+		err = fastrpc_mdctx_rpc(fastrpc_mdctx_member_fl(mdctx, i),
+					FASTRPC_MDCTX_SETUP, mdctx->ctx, i,
+					mdctx->instance_ids, mdctx->phys_ids,
+					mdctx->client_ids, num);
+		if (err)
+			goto err_dereg;
+		registered = i + 1;
+		if (mdctx->single_domain)
+			break;
+	}
+
+	manage->ctx = mdctx->ctx;
+
+	spin_lock(&fl->lock);
+	list_add_tail(&mdctx->node, &fl->mdctxs);
+	spin_unlock(&fl->lock);
+
+	kfree(fds);
+	return 0;
+
+err_dereg:
+	for (i = 0; i < registered; i++)
+		fastrpc_mdctx_rpc(fastrpc_mdctx_member_fl(mdctx, i),
+				  FASTRPC_MDCTX_REMOVE, mdctx->ctx, i,
+				  mdctx->instance_ids, mdctx->phys_ids,
+				  mdctx->client_ids, num);
+	ida_free(&fastrpc_mdctx_ida, (unsigned int)mdctx->ctx);
+err_free:
+	fastrpc_mdctx_free(mdctx);
+	kfree(fds);
+	return err;
+}
+
+static int fastrpc_delete_context(struct fastrpc_user *fl, u64 ctx)
+{
+	struct fastrpc_mdctx *mdctx = NULL, *iter;
+
+	/*
+	 * Only this fd's own contexts are searched, so a client cannot
+	 * destroy another client's context.
+	 */
+	spin_lock(&fl->lock);
+	list_for_each_entry(iter, &fl->mdctxs, node) {
+		if (iter->ctx == ctx) {
+			mdctx = iter;
+			list_del(&mdctx->node);
+			break;
+		}
+	}
+	spin_unlock(&fl->lock);
+
+	if (!mdctx)
+		return -EINVAL;
+
+	return fastrpc_mdctx_destroy(mdctx);
+}
+
+static int fastrpc_mdctx_manage(struct fastrpc_user *fl, char __user *argp)
+{
+	struct fastrpc_ioctl_mdctx_manage manage;
+	u32 i;
+	int err;
+
+	if (copy_from_user(&manage, argp, sizeof(manage)))
+		return -EFAULT;
+	for (i = 0; i < ARRAY_SIZE(manage.reserved); i++)
+		if (manage.reserved[i])
+			return -EINVAL;
+
+	switch (manage.req) {
+	case FASTRPC_MDCTX_SETUP:
+		err = fastrpc_create_context(fl, &manage);
+		if (!err && copy_to_user(argp, &manage, sizeof(manage))) {
+			/*
+			 * Userspace never received the context id and so can never
+			 * remove it; tear it down here rather than leak it until
+			 * this fd is closed.
+			 */
+			fastrpc_delete_context(fl, manage.ctx);
+			err = -EFAULT;
+		}
+		break;
+	case FASTRPC_MDCTX_REMOVE:
+		err = fastrpc_delete_context(fl, manage.ctx);
+		break;
+	default:
+		err = -EINVAL;
+		break;
+	}
+
+	return err;
+}
+
 static int fastrpc_cb_init(struct platform_device *pdev)
 {
 	struct fastrpc_channel_ctx *cctx;
@@ -2631,9 +3009,6 @@ enum fastrpc_dsp_type {
 	FASTRPC_MAX_DSP_TYPE,
 };
 
-/* Scale factor the DSP firmware uses to combine a dsp_type and instance_id into one phys_id */
-#define FASTRPC_UNIQUE_ID_CONST	1000
-
 static u32 fastrpc_get_dsp_type(const char *domain)
 {
 	if (!strncmp(domain, "cdsp", 4))
diff --git a/include/uapi/misc/fastrpc.h b/include/uapi/misc/fastrpc.h
index ba1ea5ed42..f734ead213 100644
--- a/include/uapi/misc/fastrpc.h
+++ b/include/uapi/misc/fastrpc.h
@@ -18,6 +18,7 @@
 #define FASTRPC_IOCTL_MEM_UNMAP		_IOWR('R', 11, struct fastrpc_mem_unmap)
 #define FASTRPC_IOCTL_SET_OPTION	_IOWR('R', 12, struct fastrpc_ioctl_set_option)
 #define FASTRPC_IOCTL_GET_DSP_INFO	_IOWR('R', 13, struct fastrpc_ioctl_capability)
+#define FASTRPC_IOCTL_MDCTX_MANAGE	_IOWR('R', 14, struct fastrpc_ioctl_mdctx_manage)
 
 /**
  * enum fastrpc_map_flags - control flags for mapping memory on DSP user process
@@ -169,4 +170,25 @@ struct fastrpc_ioctl_capability {
 	__u32 reserved[4];
 };
 
+/* "req" values for struct fastrpc_ioctl_mdctx_manage */
+#define FASTRPC_MDCTX_SETUP	0	/* create a multi-domain context */
+#define FASTRPC_MDCTX_REMOVE	1	/* destroy a multi-domain context */
+
+/*
+ * Manage a multi-domain context, which groups remote sessions so they can be
+ * driven together (for example multi-core inferencing). A context is either
+ * several sessions on the same DSP or one session on each of several distinct
+ * DSPs, never a mix. On FASTRPC_MDCTX_SETUP the caller passes, in @client_fds,
+ * the fds returned by open() on the fastrpc device nodes of the sessions to
+ * group, and the kernel returns a context id in @ctx. On FASTRPC_MDCTX_REMOVE
+ * the caller passes that context id in @ctx.
+ */
+struct fastrpc_ioctl_mdctx_manage {
+	__u32 req;		/* in: FASTRPC_MDCTX_SETUP or FASTRPC_MDCTX_REMOVE */
+	__u32 num_client_fds;	/* in (setup): number of fds in @client_fds */
+	__u64 client_fds;	/* in (setup): pointer to __s32[num_client_fds] */
+	__u64 ctx;		/* setup: [out] created id; remove: [in] id to destroy */
+	__u32 reserved[8];
+};
+
 #endif /* __QCOM_FASTRPC_H__ */

-- 
2.34.1

