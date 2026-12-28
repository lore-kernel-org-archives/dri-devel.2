Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F45606A693
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pCB7/h6B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JQw4NR96
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D569910E7DE;
	Mon, 28 Dec 2026 05:37:32 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7670B10E5F9
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:37:21 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3otWG2965659
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:37:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 T6bbpFdyKpVkEwPAS2c5wxet/B00v+xR3/Uwet6L2bo=; b=pCB7/h6BbFE34rhd
 0/dkGpcNrUxLfPHugOhXYWvlfwhWmWwPk62zZ+umJtyanQgWOXryXIf50jwlOp2T
 m5Ut0iF4WICqLrpYDp26qZiN9Ni9K/pQXR6O/F/NhhfxAHjrF/Fe9mmDnw2aZhdF
 Q62xMyDQ8PZXTEgxk2vH1Ry16AHmk/b5Oj5sr1BAuAU7B5n3yCiEFiKDM0zXCk0W
 B80DpC/fnMGf+RkYKPRKtVNSwJiSzHWsL0Pucvuow1jDFrYmUefX7LASGazv8ns+
 6mkY/HrDiSirCSPdd3+ihWXNr20Q29RCMBA4nOpkqLt2RYF3OyvtucDL4e8UYAE9
 +VaGnw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fc5q7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:37:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b9c4f48a79so5552638a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436240; x=1799041040;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T6bbpFdyKpVkEwPAS2c5wxet/B00v+xR3/Uwet6L2bo=;
 b=JQw4NR96qk9T6RGoZAjqn7xEMucDHop/wFSXTqxHyDqlegVizUSzUL7wcoE/npsrCa
 p2pm8ZwK5fF+YanEN8ctxnrgUghAXi5HE1LhtiouK6VWHkd+9cWDVJ9mpv+V/xzrEKmd
 WszBez4ieaG+8S/uDonYJLSZzBoRqB6Z/JN/c5lIUYAPHOa2x4CemvehBpkVdgpAu/zU
 qDu9JIyU7258KjpOmDuBv5Wsotk67dofvXgXBSKQn/NKfyZdjknTk5/n3xHK70SwU2k/
 zdHNMVw3uTTcsAvvwCJa73XUaPkzJ5zeunk8RiagtHD/FidFW4jil7k6nYJAVcnklopQ
 V6Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436240; x=1799041040;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=T6bbpFdyKpVkEwPAS2c5wxet/B00v+xR3/Uwet6L2bo=;
 b=06Rx6L6ZBNYUD5i/8nTuyRW2jtARJWGZN4rRCuQpC+boEEvZRt91Og+pW9KVlgSqpX
 n605RiKvS8MygC2xniYG1j6sQ4XJaIyBTpr7s823K6DBLBN1XZ7+CBVywWAqFiKsG6ez
 z3SSfv1lNohgbDFo37W8lf/vh1ki4y84VyhqZ73JlOIPVx8oh5z8mx40yGDtkJ7r3nWD
 8nptj+6ArP0Iikxt3CmsRsxig4M86iOQdpSzICaO++s8pN0PiA14NQmOFMWQGhyqzI10
 7VxKRp4DnqDOjPMBUuNOcoRX65SKlXfkkF8bxKVySv2arSdl5LOtDj8aUhNEYHwwMwfO
 HQqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHRbeVFZ7RRa0HaoLM44TLTtKrXdz3sll0ACM7TgjurhuomyuuBjelpoKZnCHjXKjDalqlMfMA6yL8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGtiMfS1oULp5AThiGYkQOJnGruKa6hGK7eUZX0uYCsBJ1G087O
 vBKyvGb6NnUcCRG9kufZOSnwlTYeXPPUFsOMBI7rbAIiFedRIqvTY/3F3eKkvJ45R1c9yLOyhaX
 zF5fluWGaY+xpnOIBkJa/XKc6sCJs6FOtKRk6E4g7kdDnj14X8ee8zmwFiMfYK/D3gyywg4Y=
X-Gm-Gg: AZFdTZc4X1NsIbvgUizbKo2GCsVYjQgbhc1irSkpHl0sHIpaHTskc364WsX0Rnl7d2w
 rVR8pSfX0OrGmdb8VGCJoqSvyrb43PsLw58K2ckFSe76oQmlPCIDTzMaw2/NZuDNwqVPMwkJ1Tj
 bGk7egpLrau1HUfwrH2+P2G+kcL3NDrW4QCph46sR/Jj2L8bJinPcLZshCyehwWow+OgzmKFrGB
 IzScWQc4MAafFlOT9kNbIf6W50icg8KwTGiBxHYQAnp95TxqQyJ/KTD9wkhrP4Ox60OdoLLzhQo
 VVWLIYCMYeszIoubJfTYvD811bsicWGm+qQutxvZvYsmsGG80vrl+HLgG/jZseRP2UthAb9y4kO
 iZ5HHZte+C/fEs4voCC4PmRJFTgDsvAfij1Ruje7P99a4ofhzqml9lOluJWr40tAm+oJlZopio/
 9ObTCWFNLzHPWYvok=
X-Received: by 2002:a17:90b:5604:b0:3bc:bb7:428 with SMTP id
 98e67ed59e1d1-3bc0bb7075dmr8799072a91.28.1798436240059; 
 Sun, 27 Dec 2026 21:37:20 -0800 (PST)
X-Received: by 2002:a17:90b:5604:b0:3bc:bb7:428 with SMTP id
 98e67ed59e1d1-3bc0bb7075dmr8799056a91.28.1798436239444; 
 Sun, 27 Dec 2026 21:37:19 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.37.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:37:18 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:42 +0530
Subject: [PATCH v5 11/26] accel/qda: Add RPMsg send and response dispatch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-11-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=13387;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=u8Q/vS5acNMgwMXbNofz/gUNomZ9rU6qFbEtGItczPk=;
 b=mxLUUVod6zZuTct66/RDIk+7+1EiJ8RDDHg/T40MoMAxzCr8FgbCmq1CBhnFNbDEMmWBbmfkF
 te4ERRysj3vA0qrlFAsMKz454p3TRaAJHd9fS5PDYhzEIwrculMsT3r
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-GUID: GxKWMrCGM5DgMyy7HsiFq1Cb_0jTiiCF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX/U3jOea3axXx
 Fc/MtytrA764lBh++njIVsbFoh4Q0OQHyTWgUMeh+sPYwv34/s/sFazLeSYRunbg1b327FBoj5t
 6cMUNozZpMabDHfuXjHSoiJleL0brJKRyhVqQGl2ipYCjmtQwoSGhh79TSpa0c5lxxziFBwyzbA
 DBLyuPKbq2RdyKV5lPBaDavp8uxynmwJt+qJy0CBdJNFwwn0lCWUlpOSBfC8Bqj6Mm/oo2O1olY
 DLrP+35S348RIQ3TmQUnjFqUejvLNTc5tzhYPotKRCZUemon8+xnXQsNJLMFsBjEz8mLS9Kxdba
 GqWarBTHhXNGtYXWWXxrx59aVAyIuEnwIQpLJdwpMgzWetYgcychjh8g8iAC0+z5nCnRWIF4AzO
 RFYfYJj9wX31gT9WtEfvxZGZ4E+3742nvAjj2PxE8BUOfUnZO647omNpjGyI5PUH9Tghsbi/e4C
 7ERMCeOoHpa92PeV00g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXzdCdlf1KheUw
 YoeUABozVQ5yTFglW+1WEbqsMPuFsYm9j53WO+Z5zi/mNMdhxCrSZnup9/PD5xA3wBJtzWQA46d
 UMEAyuLz4F3kGU7Lr6Yf23Ob87pEzXs=
X-Proofpoint-ORIG-GUID: GxKWMrCGM5DgMyy7HsiFq1Cb_0jTiiCF
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b31f590 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ALPdIX-_3cNiGYxYiwMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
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

An invocation reaches the DSP as an rpmsg message, and the DSP answers
with a second message naming the invocation. Add both directions, along
with the wire message itself and the kernel-side bookkeeping that is
carried alongside it.

Sending takes a reference on the invocation for the response handler, so
the invocation stays alive even if its caller stops waiting for the
answer. If the send fails, that reference is dropped again here, because
no response will come to drop it.

A response is data the DSP wrote, so the handler checks that the whole
message is there before reading any of it, then looks the invocation up
by the context ID the DSP echoed. Context IDs are narrow and get reused,
so a late or duplicate response can name an ID that now belongs to a
newer invocation. The handler compares the sequence number as well and
drops a response that does not match, rather than completing the wrong
invocation early.

The handler runs in atomic context, and dropping the last reference
frees the context's DMA buffers, so that reference is dropped from a
worker instead.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_fastrpc.c |  79 +++++++++++++++++++++++++++
 drivers/accel/qda/qda_fastrpc.h |  51 +++++++++++++++++-
 drivers/accel/qda/qda_rpmsg.c   | 115 +++++++++++++++++++++++++++++++++++++---
 drivers/accel/qda/qda_rpmsg.h   |  26 +++++++++
 4 files changed, 263 insertions(+), 8 deletions(-)

diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 5b1bf6a226fa..cc8f4c374e8c 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -22,6 +22,84 @@ void qda_fastrpc_context_free(struct kref *ref)
 	kfree(ctx);
 }
 
+static void qda_fastrpc_context_put_wq(struct work_struct *work)
+{
+	struct qda_fastrpc_invoke_ctx *ctx =
+		container_of(work, struct qda_fastrpc_invoke_ctx, put_work);
+
+	kref_put(&ctx->refcount, qda_fastrpc_context_free);
+}
+
+/**
+ * qda_fastrpc_claim_send_ref() - Take over the send path's reference
+ * @ctx: Invocation to claim the reference on
+ *
+ * The send path takes a reference on behalf of whoever finishes the
+ * invocation, and exactly one of the response callback and the teardown that
+ * fails outstanding invocations may drop it. Both call this: it clears
+ * @send_ref_held under the xarray lock and tells the caller whether it is the
+ * one that cleared it, so only that caller drops the reference.
+ *
+ * Return: %true if the caller now owns the send path's reference
+ */
+bool qda_fastrpc_claim_send_ref(struct qda_fastrpc_invoke_ctx *ctx)
+{
+	bool claimed;
+
+	guard(spinlock_irqsave)(&ctx->qdev->ctx_xa.xa_lock);
+
+	claimed = ctx->send_ref_held;
+	ctx->send_ref_held = false;
+
+	return claimed;
+}
+
+/**
+ * qda_fastrpc_claim_response() - Find the invocation a response names
+ * @qdev: Device the response arrived on
+ * @wire_ctx: Context value the DSP echoed back
+ *
+ * Looks the invocation up, checks that the response is not a stale one for a
+ * recycled ID, and claims the send path's reference, all under the xarray
+ * lock. Doing the three together is what makes the lookup safe: the entry is
+ * erased only when the last reference goes, which also takes that lock, so an
+ * invocation found here cannot be freed before its reference is claimed.
+ *
+ * Return: The invocation, with the send path's reference now owned by the
+ * caller, or %NULL if there is nothing to complete
+ */
+struct qda_fastrpc_invoke_ctx *qda_fastrpc_claim_response(struct qda_dev *qdev, u64 wire_ctx)
+{
+	struct qda_fastrpc_invoke_ctx *ctx;
+
+	guard(spinlock_irqsave)(&qdev->ctx_xa.xa_lock);
+
+	ctx = xa_load(&qdev->ctx_xa, FIELD_GET(QDA_FASTRPC_CTXID_MASK, wire_ctx));
+	if (!ctx)
+		return NULL;
+
+	/*
+	 * Context IDs are only 8 bits wide and are recycled once an invocation
+	 * is freed, so a late or duplicate response may name an ID that now
+	 * belongs to a newer one. The sequence number tells the two apart.
+	 */
+	if (FIELD_GET(QDA_FASTRPC_CTXID_SEQ_MASK, wire_ctx) !=
+	    FIELD_GET(QDA_FASTRPC_CTXID_SEQ_MASK, ctx->ctxid))
+		return NULL;
+
+	/*
+	 * A duplicate response, or one that raced the teardown of outstanding
+	 * invocations, finds the reference already claimed and must neither
+	 * complete the invocation again nor drop a reference it does not own.
+	 */
+	if (!ctx->send_ref_held)
+		return NULL;
+
+	ctx->send_ref_held = false;
+
+	return ctx;
+}
+
 /**
  * qda_fastrpc_context_alloc() - Allocate an invocation and give it an ID
  * @qdev: Device the invocation is issued on
@@ -48,6 +126,7 @@ struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev)
 		return ERR_PTR(-ENOMEM);
 
 	init_completion(&ctx->work);
+	INIT_WORK(&ctx->put_work, qda_fastrpc_context_put_wq);
 	kref_init(&ctx->refcount);
 	ctx->qdev = qdev;
 	/* Anything but a status the DSP could send, until it answers */
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index b6daf5b44149..3d42d1d68b6c 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -10,6 +10,7 @@
 #include <linux/completion.h>
 #include <linux/kref.h>
 #include <linux/types.h>
+#include <linux/workqueue.h>
 
 struct qda_dev;
 
@@ -28,6 +29,43 @@ struct qda_dev;
 #define QDA_FASTRPC_CTXID_SEQ_MASK	GENMASK_ULL(63, 16)
 #define QDA_FASTRPC_CTXID_MAX		(QDA_FASTRPC_CTXID_MASK >> 8)
 
+/**
+ * struct qda_fastrpc_msg - FastRPC wire message for remote invocations
+ *
+ * Sent to the remote processor via RPMsg. This is the exact layout
+ * the DSP expects; do not reorder or add fields without DSP firmware
+ * coordination.
+ */
+struct qda_fastrpc_msg {
+	/** @remote_session_id: Session identifier on the remote processor */
+	int remote_session_id;
+	/** @tid: Thread ID of the invoking thread */
+	int tid;
+	/** @ctx: Context identifier for matching request/response */
+	u64 ctx;
+	/** @handle: Handle of the remote method to invoke */
+	u32 handle;
+	/** @sc: Scalars value encoding in/out buffer counts */
+	u32 sc;
+	/** @addr: Physical address of the message payload buffer */
+	u64 addr;
+	/** @size: Size of the message payload in bytes */
+	u64 size;
+} __packed;
+
+/**
+ * struct qda_msg - FastRPC message with kernel-internal bookkeeping
+ */
+struct qda_msg {
+	/**
+	 * @fastrpc: Wire-format message sent to the DSP via RPMsg.
+	 * Must be the first member.
+	 */
+	struct qda_fastrpc_msg fastrpc;
+	/** @fastrpc_ctx: Back-pointer to the owning invocation context */
+	struct qda_fastrpc_invoke_ctx *fastrpc_ctx;
+};
+
 /**
  * struct qda_fastrpc_invoke_ctx - One invocation in flight
  */
@@ -56,12 +94,23 @@ struct qda_fastrpc_invoke_ctx {
 	 * outstanding invocations have to drop that second reference, and
 	 * exactly one of them may do so. Each test-and-clears this flag under
 	 * the xarray lock, so whichever gets there first owns the drop and
-	 * the other leaves it alone.
+	 * the other leaves it alone. Holding that particular lock is what also
+	 * makes a lookup safe to pair with the claim: the invocation leaves
+	 * the table only when its last reference goes, which takes the same
+	 * lock.
 	 */
 	bool send_ref_held;
+	/**
+	 * @put_work: Drops the response callback's reference from process
+	 * context, since the callback runs in atomic context and the final
+	 * put frees DMA memory.
+	 */
+	struct work_struct put_work;
 };
 
 struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev);
 void qda_fastrpc_context_free(struct kref *ref);
+bool qda_fastrpc_claim_send_ref(struct qda_fastrpc_invoke_ctx *ctx);
+struct qda_fastrpc_invoke_ctx *qda_fastrpc_claim_response(struct qda_dev *qdev, u64 wire_ctx);
 
 #endif /* __QDA_FASTRPC_H__ */
diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
index 7f08da391742..a99ca8fc28e7 100644
--- a/drivers/accel/qda/qda_rpmsg.c
+++ b/drivers/accel/qda/qda_rpmsg.c
@@ -1,14 +1,18 @@
 // SPDX-License-Identifier: GPL-2.0-only
 // Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 #include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/completion.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/rpmsg.h>
-#include <linux/string.h>
+#include <linux/wait.h>
 #include <drm/drm_print.h>
 
 #include "qda_cb.h"
 #include "qda_drv.h"
+#include "qda_fastrpc.h"
+#include "qda_rpmsg.h"
 #include "qda_soc.h"
 
 static const struct of_device_id qda_rpmsg_of_match[] = {
@@ -62,16 +66,113 @@ static struct qda_dev *qda_rpmsg_alloc_and_init_qdev(struct rpmsg_device *rpdev)
 	return qdev;
 }
 
-/*
- * Registering a callback is what makes the rpmsg core create the endpoint
- * for this channel in rpmsg_dev_probe(), which the driver needs in order to
- * reach the DSP at all, so the callback is registered from the start and
- * drops the messages it has no use for.
+/**
+ * qda_rpmsg_send_msg() - Send a packed invocation to the remote processor
+ * @qdev: QDA device structure
+ * @msg: Packed message to send
+ *
+ * Takes a reference on the invocation context on behalf of whoever finishes
+ * the invocation, which keeps the context alive until the DSP has replied.
+ *
+ * The reference is recorded in @send_ref_held under the xarray lock before
+ * the message goes out, so a response that arrives while this function is
+ * still running already finds it set. Only one of the response callback and
+ * the teardown that fails outstanding invocations can then claim it, and a
+ * failed send claims it back the same way rather than assuming it is still
+ * the owner.
+ *
+ * Return: 0 on success, negative error code on failure
  */
+int qda_rpmsg_send_msg(struct qda_dev *qdev, struct qda_msg *msg)
+{
+	struct qda_fastrpc_invoke_ctx *ctx = msg->fastrpc_ctx;
+	int ret, idx;
+
+	if (!drm_dev_enter(&qdev->drm_dev, &idx))
+		return -ENODEV;
+
+	if (!qdev->rpdev) {
+		ret = -ENODEV;
+		goto out_exit;
+	}
+
+	kref_get(&ctx->refcount);
+	scoped_guard(spinlock_irqsave, &qdev->ctx_xa.xa_lock)
+		ctx->send_ref_held = true;
+
+	ret = rpmsg_send(qdev->rpdev->ept, &msg->fastrpc, sizeof(msg->fastrpc));
+	if (ret) {
+		drm_err_ratelimited(&qdev->drm_dev, "Failed to send rpmsg: %d\n", ret);
+		if (qda_fastrpc_claim_send_ref(ctx))
+			kref_put(&ctx->refcount, qda_fastrpc_context_free);
+	}
+
+out_exit:
+	drm_dev_exit(idx);
+
+	return ret;
+}
+
+/**
+ * qda_rpmsg_wait_for_rsp() - Wait for the DSP to answer an invocation
+ * @ctx: FastRPC invocation context
+ *
+ * Return: 0 once the response arrived, or -ERESTARTSYS if a signal
+ * interrupted the wait
+ */
+int qda_rpmsg_wait_for_rsp(struct qda_fastrpc_invoke_ctx *ctx)
+{
+	return wait_for_completion_interruptible(&ctx->work);
+}
+
 static int qda_rpmsg_cb(struct rpmsg_device *rpdev, void *data, int len,
 			void *priv, u32 src)
 {
-	return 0;
+	struct qda_dev *qdev = dev_get_drvdata(&rpdev->dev);
+	struct qda_invoke_rsp *resp_msg = data;
+	struct qda_fastrpc_invoke_ctx *ctx;
+	int ret = 0, idx;
+
+	if (!qdev)
+		return -ENODEV;
+
+	if (!drm_dev_enter(&qdev->drm_dev, &idx))
+		return -ENODEV;
+
+	if (len < sizeof(*resp_msg)) {
+		ret = -EINVAL;
+		goto out_exit;
+	}
+
+	/*
+	 * The lookup, the stale-response check and taking the send path's
+	 * reference all happen under the xarray lock, so the invocation cannot
+	 * be freed between being found and being claimed. Anything the response
+	 * does not match, or that something else has already finished, leaves
+	 * nothing to do here.
+	 */
+	ctx = qda_fastrpc_claim_response(qdev, resp_msg->ctx);
+	if (!ctx) {
+		drm_dbg_driver(&qdev->drm_dev, "Nothing to complete for response 0x%llx\n",
+			       resp_msg->ctx);
+		ret = -ENOENT;
+		goto out_exit;
+	}
+
+	ctx->retval = resp_msg->retval;
+	complete(&ctx->work);
+
+	/*
+	 * Release the reference just claimed. This callback runs in atomic
+	 * context, and if it drops the last reference the context's DMA
+	 * buffers are freed, which must not happen here.
+	 */
+	schedule_work(&ctx->put_work);
+
+out_exit:
+	drm_dev_exit(idx);
+
+	return ret;
 }
 
 static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
diff --git a/drivers/accel/qda/qda_rpmsg.h b/drivers/accel/qda/qda_rpmsg.h
new file mode 100644
index 000000000000..a70f4a80808d
--- /dev/null
+++ b/drivers/accel/qda/qda_rpmsg.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QDA_RPMSG_H__
+#define __QDA_RPMSG_H__
+
+#include "qda_drv.h"
+#include "qda_fastrpc.h"
+
+/**
+ * struct qda_invoke_rsp - Response structure for FastRPC invocations
+ */
+struct qda_invoke_rsp {
+	/** @ctx: Invoke caller context for matching request/response */
+	u64 ctx;
+	/** @retval: Return value from the remote invocation */
+	int retval;
+};
+
+/* RPMsg transport layer functions */
+int qda_rpmsg_send_msg(struct qda_dev *qdev, struct qda_msg *msg);
+int qda_rpmsg_wait_for_rsp(struct qda_fastrpc_invoke_ctx *ctx);
+
+#endif /* __QDA_RPMSG_H__ */

-- 
2.34.1

