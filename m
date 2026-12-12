Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90E7606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kgocjj5h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F187Dhle
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43BC810E4C6;
	Sat, 12 Dec 2026 05:25:32 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65C4610E4A6
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:25:18 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58axl733747
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:25:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 LqjMRaDV8GTrV/3SZIUKYc5IX+okd7ytGyuZMwu+NWQ=; b=Kgocjj5hBhjQhNtP
 6N9K/N/3p/p52zzKZCoiZ4sOHk3EPXqJ/YEZuTSFxN2qXDHonZZbgoy5h/ZF70ql
 Tfu9oOzwOyJ+CAWRT+cSC8lk3AWRIUU+EES5vvMUctFi6Lj7yTddlqs+hhC2yujx
 nahbQW4r86YNV7fjkXND2TNqmpdET3ha3jQPvwIE+8PxnK/vulnbgcMcIMPErqlm
 pTO2Fwig6GT+a2WLs10JsLxRBt6SOlBuJE7UQKOL+X4w4Dh1wCu0ZbPVrIujXsnT
 t5Mwj4tA74Al2XAxVtUVJ7S3IWoQ3yVuJcqUDSXcmcNcVJnAucdxsiZHKdb0xsg9
 /dg01w==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqr29e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:25:17 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id
 41be03b00d2f7-cd60e4e8bc3so1217286a12.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797053117; x=1797657917;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LqjMRaDV8GTrV/3SZIUKYc5IX+okd7ytGyuZMwu+NWQ=;
 b=F187DhleNlkyaHfeGPnuM3JRuQQJK5hjvvBGyI6gVDaMh7wt2/qpk6RO2Js92PAT6g
 G4XAsXjrXmRo1BGNmXzV+N7KvESqMsqnula/336gvE2FzIQWpGOOCmj8laHwDVAxR7s2
 71XDHCg9ibK7dRgKGKm89P1BXankgurh902vKee55vT8ZCrLKhgN8w0Sc1i+obIMrWfr
 bucGsVZYBpx/KbPEI8vV88tL0b7ivodHnqww+oJlJFKixSrQT4ZefQwhvOLwe/hhNcz8
 u2qCFxlxeicjpjyUABtYC5HVTAJKmV47CkDMQrfDUPHX8Fs3WW/Z/VQA7HJDQCtVIJji
 dGzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797053117; x=1797657917;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LqjMRaDV8GTrV/3SZIUKYc5IX+okd7ytGyuZMwu+NWQ=;
 b=TGIlvJYgbbkN9zT/pt5WfxM9zc4edMhAIJj5JHtkOdbzAyVywUN71Yb3vJTJUCGhVH
 z03Q8hxfpdXeTXDQPVdx8Q7F3JShmGXKf3jfuEzxW3BH8LHRYO6zCsPtaR0dvz+4pA2t
 OnvNJ6kf3ZJ1naDI/XXMZqriO3rv/SE4wnsMtWtZNPpRae/yytIJkqdoMqGiG88OQtZ7
 NT5OWa+WyD2GUPe72oAj/UGQ0a/Yl5eBrPkIw2fPguyx1pGM+uZE1B0a7C9ruFoN6xan
 fa/Z34x0nlaP28rJauLLiI569N6h3jDs1ASGUoZBrAyp+zMVI5zMNnEblBTV6PF+urx8
 SEuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEe9GRgDydwuq/B2Dxc0fGbGd8uxApheeNBMW+zP1Waf9Jn7gXyKXzWIM5kLDCSbrrIjoimMo/4Rrs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEPIHzViSJol9dYKB84D55PiNMi/u1iMYfij0cGq0Y/kT2vIc97
 qgTIQ8UDcaOuCYMXpbVkCQlNTcpOdShimbkaHUqY1oZFJzWOvedw6RjBMqMV+1UjzTWL4qdXUPX
 oYiZBRhsPkoWTtnXihtnA8bvzb2FOzmudVnj7Q3/lw99PA6X43A+MOkx0evEfLjco2SQq65M=
X-Gm-Gg: AZFdTZcf6v+A7WKM0tsg8pxiN0eLaR2DXmAqJC/PD0HwzQQwEkygDN1fGZiOjRuQE4h
 4tQiNakLxa7mkVNbA8nQpbKVW8+sqo463E/cl0DsDiZXgBUaQgDg0GpyYTAc6wtpdHPtOCG4+go
 HDjJLzqX/RDIeFu2Vvbj++Yzg154TwESiISgaXyviOKKhxKv/GW3ZqPWpOeMYcSEDz+7D4mPg7j
 PBv3vAFTugLM+0mNTfv66Ldx3YPVCRZySTFVYAFWPt627us2tWjiQlCq4e+tRbgGyrWjdLPUmSV
 q+w7LWMHD3o3UsbXrec04MEOMraXqGtdSkvzvWoGzp/ziXzdrbIEszdaats+RN4ETaZbJafrEh5
 nqItKwZx9dnObmnOaj8QfJVJs2eylp6aOS/nNyVLjM4dulSwlQ5hjuFWTzSk=
X-Received: by 2002:a17:90b:4a91:b0:3ac:83c1:2c0 with SMTP id
 98e67ed59e1d1-3b8ba8b49d0mr3884789a91.64.1797053116565; 
 Fri, 11 Dec 2026 21:25:16 -0800 (PST)
X-Received: by 2002:a17:90b:4a91:b0:3ac:83c1:2c0 with SMTP id
 98e67ed59e1d1-3b8ba8b49d0mr3884780a91.64.1797053115984; 
 Fri, 11 Dec 2026 21:25:15 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d7b7dsm6839613a91.11.2026.12.11.21.25.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 21:25:15 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 10:55:08 +0530
Subject: [PATCH v2 1/2] misc: fastrpc: query the dsp capabilities during
 probe time
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-master-v2-1-b839181438ec@oss.qualcomm.com>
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
X-Proofpoint-GUID: -2ca2VOIdBAUR3T6hfZhsiAzPdmw_9tI
X-Proofpoint-ORIG-GUID: -2ca2VOIdBAUR3T6hfZhsiAzPdmw_9tI
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1cdabd cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=YTtfn113Cs-F0t8Y9QMA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX1eRxOTslxLge
 +fl1MmASNpo3j0He/qeePCyc5mtyFyeBN05hsFtFhtB/eVaYoTa8rfq3OEabtyvaiMvMZLh3ggy
 hlcr5chonjsbuMvJvVV0+FsjMclELZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX+9lvBTj1o0+k
 mUQ4SPeCsyvvCxehrF7hwJ20PEZuxSRLDzFf/aeodqK1ltvhmWl5+fMtI20Wf8OJ0JxYFpex7is
 Gp3IShZOjviAuE5vuqeDkhrUMO8bDNJw5KRNn2O6kuFC/Mqh9o4rwP2HUW6uSuXMGszKUENPozj
 WP8pV4r6F2teNHKJr1ZlRaubxpPAYOerWWopLD5wqcR+RuR98jj6RimF9p89Z71oKf2AB0n07SD
 gWWqWWmEyc4osVCqU07Yt7n7Kwq+Kdt70Z9gRFX2OMaYWzVT5UkGjMrnNjheCvhgWzySB1leuSs
 1PYstVUm+b/5stA6zJn01ZFuBduVROCdRJNdefJZoAPBq2VdtlGwn43TfjCg7j+dI9T2r5DGShY
 mZw9Y9vQ2C1MtGUnrzMJpQ8DnQK2tpvfAAXkJ//e8XvBmqxWHJpfArPWsrdapZtcOAyTq246fP2
 GndjJGlH4NeP1PJlSwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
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

fastrpc_rpmsg_probe() currently registers the FastRPC device nodes
synchronously before returning, with no way to know the DSP's
compute capability at that point. A later change needs that
capability available at probe time, to decide per domain whether an
additional unsigned PD device node should be created, and further
capability-driven decisions are expected to build on this same
probe-time query going forward, so it's worth having the capability
cached and ready rather than queried ad hoc per feature.

Move device node registration into fastrpc_register_devices(), and
run it from a new per-channel ordered workqueue instead of inline in
probe(): queue a work item that first queries the DSP for its
attributes using a throwaway fastrpc_user/session, caches the result
in cctx->dsp_attributes, and then calls fastrpc_register_devices().
Probe returns immediately without waiting on the DSP.

The duplicate-ADSP-session block is also moved into
fastrpc_register_devices(), ahead of any fastrpc_device_register()
call: since device node registration now happens after
fastrpc_cb_devices_create() instead of before it, sessions may
already be allocated by the time the node appears, and duplicating
session state before exposing the node avoids copying a session that
a racing open() has already marked used.

fastrpc_rpmsg_remove() cancels and drains the capability-query work
(after notifying any in-flight invocation so it can't stay blocked
on a DSP that is going away) before destroying the workqueue, so the
work can never run against a channel that has already been torn
down. Device node deregistration is kept after this drain, since the
capability-query work may still be the one registering the nodes.

Device registration moving out from under probe()'s synchronous
control also means fastrpc_device_open() can no longer assume that a
live device node implies a non-NULL cctx->rpdev: it now re-checks
cctx->rpdev, under the same lock fastrpc_rpmsg_remove() uses to clear
it and notify cctx->users, both before doing any work and again right
before linking the new fastrpc_user onto cctx->users.

Note: if fastrpc_register_devices() fails from within this work, it's
just logged for now; retrying is left as a follow-up.

Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 316 ++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 263 insertions(+), 53 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8..2c662d463 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -28,6 +28,7 @@
 #include <linux/bitops.h>
 #include <linux/compiler.h>
 #include <linux/iopoll.h>
+#include <linux/workqueue.h>
 
 #define ADSP_DOMAIN_ID (0)
 #define MDSP_DOMAIN_ID (1)
@@ -340,6 +341,10 @@ struct fastrpc_channel_ctx {
 	atomic_t ctx_seq;
 	u64 dma_mask;
 	const struct fastrpc_soc_data *soc_data;
+	/* Per-channel workqueue for the probe-time DSP capability query */
+	struct workqueue_struct *cap_wq;
+	struct work_struct cap_query_work;
+	char domain[8];
 };
 
 struct fastrpc_device {
@@ -1873,11 +1878,24 @@ static int fastrpc_device_open(struct inode *inode, struct file *filp)
 	struct fastrpc_channel_ctx *cctx;
 	struct fastrpc_device *fdevice;
 	struct fastrpc_user *fl = NULL;
+	struct rpmsg_device *rpdev;
 	unsigned long flags;
 
 	fdevice = miscdev_to_fdevice(filp->private_data);
 	cctx = fdevice->cctx;
 
+	/*
+	 * The device node can still be open()able for a short time after
+	 * fastrpc_rpmsg_remove() has cleared cctx->rpdev (misc_deregister()
+	 * only runs once the capability-query work is fully drained). Bail
+	 * out now instead of racing a NULL cctx->rpdev below.
+	 */
+	spin_lock_irqsave(&cctx->lock, flags);
+	rpdev = cctx->rpdev;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+	if (!rpdev)
+		return -ENODEV;
+
 	fl = kzalloc_obj(*fl);
 	if (!fl)
 		return -ENOMEM;
@@ -1898,17 +1916,32 @@ static int fastrpc_device_open(struct inode *inode, struct file *filp)
 
 	fl->sctx = fastrpc_session_alloc(fl);
 	if (!fl->sctx) {
-		dev_err_ratelimited(&cctx->rpdev->dev, "No session available\n");
+		dev_err_ratelimited(&rpdev->dev, "No session available\n");
 		mutex_destroy(&fl->mutex);
 		kfree(fl);
 		fastrpc_channel_ctx_put(cctx);
 		return -EBUSY;
 	}
 
+	kref_init(&fl->refcount);
+
+	/*
+	 * Re-check under the same lock fastrpc_rpmsg_remove() uses to clear
+	 * cctx->rpdev and notify cctx->users: either this fl is linked before
+	 * that notify loop runs (so it's included), or cctx->rpdev is already
+	 * NULL here (so it's rejected) -- never linked in and missed by it.
+	 */
 	spin_lock_irqsave(&cctx->lock, flags);
+	if (!cctx->rpdev) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		fastrpc_session_free(cctx, fl->sctx);
+		mutex_destroy(&fl->mutex);
+		kfree(fl);
+		fastrpc_channel_ctx_put(cctx);
+		return -ENODEV;
+	}
 	list_add_tail(&fl->user, &cctx->users);
 	spin_unlock_irqrestore(&cctx->lock, flags);
-	kref_init(&fl->refcount);
 
 	return 0;
 }
@@ -2604,6 +2637,196 @@ static int fastrpc_device_register(struct device *dev, struct fastrpc_channel_ct
 	return err;
 }
 
+static int fastrpc_register_devices(struct fastrpc_channel_ctx *cctx,
+				    struct rpmsg_device *rpdev)
+{
+	struct device *rdev = &rpdev->dev;
+	int err, i;
+
+	/*
+	 * Duplicate the ADSP sessions before any device node is registered
+	 * below: misc_register() lets userspace open() and allocate a
+	 * session immediately, and that allocation can mark session[sesscount - 1]
+	 * used before it's copied into the new slots.
+	 */
+	if (cctx->domain_id == ADSP_DOMAIN_ID && cctx->sesscount > 0) {
+		struct fastrpc_session_ctx *last_sess;
+		struct fastrpc_session_ctx *dup_sess;
+		unsigned long flags;
+
+		spin_lock_irqsave(&cctx->lock, flags);
+		last_sess = &cctx->session[cctx->sesscount - 1];
+		for (i = 0; i < FASTRPC_DUP_SESSIONS; i++) {
+			if (cctx->sesscount >= FASTRPC_MAX_SESSIONS)
+				break;
+			dup_sess = &cctx->session[cctx->sesscount++];
+			memcpy(dup_sess, last_sess, sizeof(*dup_sess));
+		}
+		spin_unlock_irqrestore(&cctx->lock, flags);
+	}
+
+	switch (cctx->domain_id) {
+	case ADSP_DOMAIN_ID:
+	case MDSP_DOMAIN_ID:
+	case SDSP_DOMAIN_ID:
+		/* Unsigned PD offloading is only supported on CDSP and GDSP */
+		cctx->unsigned_support = false;
+		err = fastrpc_device_register(rdev, cctx, cctx->secure, cctx->domain);
+		if (err)
+			goto err_deregister_fdev;
+		break;
+	case CDSP_DOMAIN_ID:
+	case GDSP_DOMAIN_ID:
+		cctx->unsigned_support = true;
+		/* Create both device nodes so that we can allow both Signed and Unsigned PD */
+		err = fastrpc_device_register(rdev, cctx, true, cctx->domain);
+		if (err)
+			goto err_deregister_fdev;
+
+		err = fastrpc_device_register(rdev, cctx, false, cctx->domain);
+		if (err)
+			goto err_deregister_fdev;
+		break;
+	default:
+		err = -EINVAL;
+		goto err_deregister_fdev;
+	}
+
+	return 0;
+
+err_deregister_fdev:
+	if (cctx->fdevice)
+		misc_deregister(&cctx->fdevice->miscdev);
+	if (cctx->secure_fdevice)
+		misc_deregister(&cctx->secure_fdevice->miscdev);
+
+	return err;
+}
+
+static void fastrpc_cap_query_work(struct work_struct *work)
+{
+	struct fastrpc_channel_ctx *cctx =
+		container_of(work, struct fastrpc_channel_ctx, cap_query_work);
+	struct rpmsg_device *rpdev;
+	struct device *rdev;
+	u32 *dsp_attributes;
+	struct fastrpc_user *fl;
+	unsigned long flags;
+	int err;
+
+	/*
+	 * fastrpc_rpmsg_remove() can race this work and clear cctx->rpdev
+	 * right before cancel_work_sync() waits on it. Take a stable,
+	 * locked snapshot instead of reading cctx->rpdev unlocked: if the
+	 * channel is already gone there's nothing left to query or
+	 * register, and remove() owns the teardown.
+	 */
+	spin_lock_irqsave(&cctx->lock, flags);
+	rpdev = cctx->rpdev;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+	if (!rpdev)
+		return;
+	rdev = &rpdev->dev;
+
+	fl = kzalloc_obj(*fl);
+	if (!fl)
+		goto register_devices;
+
+	spin_lock_init(&fl->lock);
+	mutex_init(&fl->mutex);
+	INIT_LIST_HEAD(&fl->pending);
+	INIT_LIST_HEAD(&fl->interrupted);
+	INIT_LIST_HEAD(&fl->maps);
+	INIT_LIST_HEAD(&fl->mmaps);
+	INIT_LIST_HEAD(&fl->user);
+	fl->cctx = cctx;
+	fl->pd = ROOT_PD;
+	kref_init(&fl->refcount);
+	fastrpc_channel_ctx_get(cctx);
+
+	fl->sctx = fastrpc_session_alloc(fl);
+	if (!fl->sctx) {
+		dev_warn(rdev, "no session for capability query, skipping\n");
+		fastrpc_user_put(fl);
+		goto register_devices;
+	}
+
+	dsp_attributes = kzalloc_objs(*dsp_attributes, FASTRPC_MAX_DSP_ATTRIBUTES);
+	if (!dsp_attributes)
+		goto err_cleanup_register;
+
+	/*
+	 * Linked into cctx->users so fastrpc_rpmsg_remove() can abort us
+	 * via fastrpc_notify_users() instead of waiting out the timeout.
+	 */
+	spin_lock_irqsave(&cctx->lock, flags);
+	if (!cctx->rpdev) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		kfree(dsp_attributes);
+		fastrpc_session_free(cctx, fl->sctx);
+		fl->sctx = NULL;
+		fastrpc_user_put(fl);
+		return;
+	}
+	list_add_tail(&fl->user, &cctx->users);
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	err = fastrpc_get_info_from_dsp(fl, dsp_attributes, FASTRPC_MAX_DSP_ATTRIBUTES);
+
+	/*
+	 * On -ETIMEDOUT, fastrpc_internal_invoke() leaves the ctx parked on
+	 * fl->pending for a possible late DSP answer or a future SSR to
+	 * resolve, and fastrpc_notify_users() can only find it through
+	 * cctx->users: unlinking fl here would orphan that ctx forever if
+	 * the DSP never answers (e.g. it crashed). Every other outcome means
+	 * the ctx is already fully unlinked, so fl can leave cctx->users now.
+	 */
+	if (err != -ETIMEDOUT) {
+		spin_lock_irqsave(&cctx->lock, flags);
+		/*
+		 * list_del_init(), not list_del(): fastrpc_user_free() removes
+		 * fl from this same list again on the final put, so leave it
+		 * pointing to itself instead of to LIST_POISON.
+		 */
+		list_del_init(&fl->user);
+		spin_unlock_irqrestore(&cctx->lock, flags);
+	}
+
+	if (err == -EPIPE) {
+		/* Channel is going away; remove() will tear it down. */
+		kfree(dsp_attributes);
+		fastrpc_session_free(cctx, fl->sctx);
+		fl->sctx = NULL;
+		fastrpc_user_put(fl);
+		return;
+	}
+
+	if (!err) {
+		spin_lock_irqsave(&cctx->lock, flags);
+		memcpy(cctx->dsp_attributes, dsp_attributes,
+		       FASTRPC_MAX_DSP_ATTRIBUTES_LEN);
+		cctx->valid_attributes = true;
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		dev_dbg(rdev, "DSP capabilities cached at probe time\n");
+	} else if (err == DSP_UNSUPPORTED_API) {
+		dev_info(rdev, "DSP does not support capability query\n");
+	} else {
+		dev_warn(rdev,
+			 "probe-time capability query failed (%d), will retry on demand\n",
+			 err);
+	}
+
+err_cleanup_register:
+	kfree(dsp_attributes);
+	fastrpc_session_free(cctx, fl->sctx);
+	fl->sctx = NULL;
+	fastrpc_user_put(fl);
+
+register_devices:
+	if (fastrpc_register_devices(cctx, rpdev))
+		dev_err(rdev, "failed to register device nodes\n");
+}
+
 static int fastrpc_get_domain_id(const char *domain)
 {
 	if (!strncmp(domain, "adsp", 4))
@@ -2792,57 +3015,25 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	if (err)
 		goto err_free_data;
 
-	switch (domain_id) {
-	case ADSP_DOMAIN_ID:
-	case MDSP_DOMAIN_ID:
-	case SDSP_DOMAIN_ID:
-		/* Unsigned PD offloading is only supported on CDSP and GDSP */
-		data->unsigned_support = false;
-		err = fastrpc_device_register(rdev, data, secure_dsp, domain);
-		if (err)
-			goto err_depopulate;
-		break;
-	case CDSP_DOMAIN_ID:
-	case GDSP_DOMAIN_ID:
-		data->unsigned_support = true;
-		/* Create both device nodes so that we can allow both Signed and Unsigned PD */
-		err = fastrpc_device_register(rdev, data, true, domain);
-		if (err)
-			goto err_depopulate;
+	strscpy(data->domain, domain, sizeof(data->domain));
 
-		err = fastrpc_device_register(rdev, data, false, domain);
-		if (err)
-			goto err_deregister_fdev;
-		break;
-	default:
-		err = -EINVAL;
+	data->cap_wq = alloc_ordered_workqueue("fastrpc_cap_wq_%s", WQ_HIGHPRI,
+					       domain);
+	if (!data->cap_wq) {
+		err = -ENOMEM;
 		goto err_depopulate;
 	}
+	INIT_WORK(&data->cap_query_work, fastrpc_cap_query_work);
 
-	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
-		struct fastrpc_session_ctx *last_sess;
-		struct fastrpc_session_ctx *dup_sess;
-		unsigned long flags;
-
-		spin_lock_irqsave(&data->lock, flags);
-		last_sess = &data->session[data->sesscount - 1];
-		for (i = 0; i < FASTRPC_DUP_SESSIONS; i++) {
-			if (data->sesscount >= FASTRPC_MAX_SESSIONS)
-				break;
-			dup_sess = &data->session[data->sesscount++];
-			memcpy(dup_sess, last_sess, sizeof(*dup_sess));
-		}
-		spin_unlock_irqrestore(&data->lock, flags);
-	}
+	/*
+	 * Device node registration (and the capability query that decides
+	 * whether an unsigned PD node is also needed) happens asynchronously
+	 * so a slow or unresponsive DSP cannot stall probe().
+	 */
+	queue_work(data->cap_wq, &data->cap_query_work);
 
 	return 0;
 
-err_deregister_fdev:
-	if (data->fdevice)
-		misc_deregister(&data->fdevice->miscdev);
-	if (data->secure_fdevice)
-		misc_deregister(&data->secure_fdevice->miscdev);
-
 err_depopulate:
 	/*
 	 * A registered device node may already have been opened, so a user
@@ -2870,19 +3061,38 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 	struct fastrpc_user *user;
 	unsigned long flags;
 
-	if (cctx->fdevice)
-		misc_deregister(&cctx->fdevice->miscdev);
-
-	if (cctx->secure_fdevice)
-		misc_deregister(&cctx->secure_fdevice->miscdev);
-
-	/* No invocations past this point */
+	/*
+	 * No invocations past this point. Do this before cancel_work_sync()
+	 * below: the probe-time capability query may be blocked waiting on a
+	 * response from the very DSP that's going away, and
+	 * fastrpc_notify_users() is what wakes it back up with -EPIPE.
+	 * fastrpc_device_open() checks cctx->rpdev under the same lock
+	 * before linking a new fl onto cctx->users, so no fl added after
+	 * this point is missed here.
+	 */
 	spin_lock_irqsave(&cctx->lock, flags);
 	cctx->rpdev = NULL;
 	list_for_each_entry(user, &cctx->users, user)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
+	/*
+	 * Wait for the capability query (and the device node registration it
+	 * may still be running) to fully finish before deregistering: it
+	 * captured rpdev before this function ran and does not re-check
+	 * cctx->rpdev, so it can still be registering the node concurrently.
+	 */
+	if (cctx->cap_wq) {
+		cancel_work_sync(&cctx->cap_query_work);
+		destroy_workqueue(cctx->cap_wq);
+	}
+
+	if (cctx->fdevice)
+		misc_deregister(&cctx->fdevice->miscdev);
+
+	if (cctx->secure_fdevice)
+		misc_deregister(&cctx->secure_fdevice->miscdev);
+
 	if (cctx->remote_heap_size && cctx->vmcount) {
 		u64 src_perms = 0;
 		int err, i;

-- 
2.34.1

