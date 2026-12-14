Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8EB606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NCIacg+d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J/x46eso
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1BD910EBAB;
	Mon, 14 Dec 2026 06:09:54 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E43210E832
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:09:37 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE3f0gZ3970537
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:09:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 K3o9hTej2I9f2rHNfZRcNRPgb4K9LOMTZS6TQA0/86g=; b=NCIacg+djSeclFXJ
 w0io4i218+XB06NlB+l/xxsv2XF/Mp71XV7TdD0kmx9XqaZJR+vB5uy+CPkJEpPX
 +uJTPX9jZrxAOtEcU009z+D4Vfjph6Qd/UdFg92qrdhth11fFRHTfdDlxvwiyVvq
 pyOygtd6aBB6J7cRgj2RMuWe9L5CUxIUAxcINJLj7o6NbiVp9jaTWHKfXkiujZdd
 pLAsoySpFDAeQaUjGfoJ7vMCjlHKZbmoeYvkrjiBXzeWSQFP2hPOnGzT19Z9RJSo
 xnx203u/qcEeQPvjI+AzTDiJTw7U814kp2MJFfNS2PKqCaW8kars+yLd2D0Ptjte
 /YYEHA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygdcjb7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:09:35 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f03aa5ff3bso14651545ad.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 22:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797228575; x=1797833375;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K3o9hTej2I9f2rHNfZRcNRPgb4K9LOMTZS6TQA0/86g=;
 b=J/x46esojW7koQabFDrq0U0hjCKr2ManevNbTxSA28TICGMP96tfvKX9ComWOsUN2o
 z0zfnDd+6GL3Rkd8ibs7cuz8YAaveczVKYhp839LTShOOBwKgQDSq5k+i+aql4X4dGEr
 xByDkQfxORGbMuahKQWjxO6Azc8u8RA+xWWsGA14qZP19dZoMk0Pr5I/tkli7WR8X0P1
 yALMdojtt10sCBDPVLobEvpfIgADQh9vJG4psmLW+kpLxaJU3d7sJMV5S+utanmmzmsa
 pRW0HTTltjnSWaXfPz2ZwYVtVtiut1H9RAphPffox83cA3r/RfFJmdTAxmRNShH1ZVhj
 qxug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797228575; x=1797833375;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K3o9hTej2I9f2rHNfZRcNRPgb4K9LOMTZS6TQA0/86g=;
 b=iOy11w9W5GNbVWQGQGy5BEXpWuR+Gi9N6r+jX3smVtsOMMe18raphJskkzUTj9o6lz
 YzzJfHXFgFaciRrRVt5tEPLQKIvvYSBV5i9X9XsV+sOXU/9R6hRImA3AEg/RXjwFSGbv
 cqJMg2rhpjAk5rdPMCouVFyzC1JrrmL+WPBgzoi1zazaOvVzOnKrgncNOR7+8Z6ZKzWc
 6KD7jiK0vWkrPeDhBVg9zAcX3bwU4wwr5PT3slFAucN9DE92wv284He5taIv1BNxQv8k
 d5VBcP5q98uFXabp5x7FfNnC+14/P8duO60iwXVUkhPOYaU5ffey6dc95F7J7EgnLlg5
 8xhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEg+xx5QKiHDyFPvTd/Tp0cZRpNCWeb9lHzSyfWqfcx5336YgpOF9BSSietAgI/F49qRhGtYVp5OcY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH1LaQXfEXTMTuMYou5hHVrYkSsemxEhiKraqSOSh7cYqPGdAmk
 T4JA8d/DdCNE6CaXBTFLAT1JyMts+AyoAWKT7N5RZ5MTrZhCifBV5jhEFpsqSzKu9Pft68sz8rK
 Jrafp9XjGXF3EBcV1D8ZxXKFa+tazin6JUNHQEajEsxCsnqsD3ehy/z1ZdR1sFgaixE/pvd0=
X-Gm-Gg: AZFdTZfkgOwlhcz+S92m0GSSNR1vvNOCWFQLcRSMOW48KV3zSn/trOZQ6WlesO0oNO7
 0s4lWGYXRwtrgKxFs8ktp2/K7NzRm3WkEV+5Xz3XehtBejjz7WYQD6vcAAPYukAHBI7VE+4uzMt
 yh0WoRdZaormGRbrdJnWjRzld2IwClSgL/QdHr/R15jZiWEeXEUGAnDft31rhQUqCF9fqYRmV5Q
 ekbitsuO7qOx5Hh/vu1YZqt8D8EvaHrYV8INnwwvFh4nnEuo/cwKgyUWK/AcyxTd1Dn5owSikT1
 taUkBkaiNASy+qXUypQ4Ty3oT8rVqTgPKVnBFav4LwS3dOpPtD3L6sqYp0N/IxMgq0IKru5id5n
 oIwxecIBurVm+b37iFQU9N2So1u3B+Eg2Qu5CEumllb2ht/xDCTc3UfFDByOHAWA8p271BBK+/E
 jRJJHH1mZX
X-Received: by 2002:a17:902:e74f:b0:2f0:ea79:1278 with SMTP id
 d9443c01a7336-2f49f544f72mr48709785ad.24.1797228574780; 
 Sun, 13 Dec 2026 22:09:34 -0800 (PST)
X-Received: by 2002:a17:902:e74f:b0:2f0:ea79:1278 with SMTP id
 d9443c01a7336-2f49f544f72mr48709595ad.24.1797228574134; 
 Sun, 13 Dec 2026 22:09:34 -0800 (PST)
Received: from hu-parihar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307b73asm31829445ad.15.2026.12.13.22.09.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:09:33 -0800 (PST)
From: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:39:09 +0530
Subject: [PATCH 2/3] misc: fastrpc: add the pooled session
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-sid-pooling-development-v1-2-e2d93fe7640f@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfXySbNVWQpS+32
 q4wxgz+0i23BMMDallwQj/P24wsuZomlzyjLsbAHDdzhpLcOS50JJHp/JPTaid4iS55e1Dao7E2
 v9SwgobpJaSoDvdcRHzMBJlRBL5+76ylKOq/eQ7Kisdz7Ep7Okg2SaLencuBQDoJYMNEqM5KAlF
 3e8bZ4fTF+KCmKWTZ9izdpLubzWQUzdHgR+b+X3GBUXGXFSzv+X7EAUkfX9WahBg6sY8NxHAt4M
 lV3GfnCMATG0LwEpwISTfVbyFG5/SLuYLEfy7BujkePp1PIVeaJpI4SiXLOb5zVXap9DRNQJMkh
 sASciNpnLQjcr9+SmZlZAmctUzdaotHB2n5tSW7CNDZXrSCKRykYkD6nJfdDPHWqYfIHWnJJ6jQ
 onLcFXPM7qB+DUHgAO3UTcuZ6rKUpP8Q7oxBDhPuwZfe0pTvcOEsMPunZMXXSHEnv149uk06ffG
 fVDUO2JmHkrdix3zjvA==
X-Proofpoint-ORIG-GUID: tQmylFq2XeEs85TQHAt4QAADHFkgfrSz
X-Proofpoint-GUID: tQmylFq2XeEs85TQHAt4QAADHFkgfrSz
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1f881f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=gYhsBk4Rnm-U93FYY7QA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX5+uKzCVyAAyb
 zKKc3cM75MzxmdhKQaD5m+32ISgjSlnPRV0XyE2ho6pNKhUNiJPnDSiJ/fx1QRujyFOAeeUGCLG
 r+4b8J39JxKCOXSMUgzpcU4uI9+ZZLY=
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

The CBs of a channel are shared by nothing today: a process owns one CB
for its whole life, and a single process cannot map more than the
address space of one CB.

Add what SID pooling needs, without turning it on. A CB gets a role,
dedicated (one process per CB, as now) or pooled, and the channel gets a
pooled session that has no device of its own. A file on the pooled
session is not tied to one CB: each buffer is mapped, or allocated,
through a CB chosen when the buffer is created. The CBs are tried one by
one, from the first pooled CB, until one can place the request; if none
can, it fails with -ENOSPC.

Attach and create of an unsigned PD (FASTRPC_MODE_UNSIGNED_MODULE, now
kept in fastrpc_user::is_unsigned_pd) join the pooled session when it is
active, and every other PD takes the first free dedicated CB. A create of
a signed PD on a file that is already on the pooled session is rejected
with -EACCES; nothing binds the pool before the type of the PD is known,
so this should not happen.

An allocation through the device fd, which can come before attach or
create, never binds the pool, because the type of the PD is not known yet
and the buffer stays mapped in its CB until it is freed: a buffer that
could belong to a signed PD must not sit in a CB that unsigned PDs share.
If every dedicated CB is taken this fails with -EBUSY instead of falling
back to the pool; that is a deliberate trade-off, failing safe beats
failing insecure.

There is no limit on the users of the pooled session: failures to spawn
a PD on the DSP, or a lack of resources, are returned to the caller.

Nothing sets the pooled session active yet: every CB stays dedicated, so
this patch changes no behaviour. The next one turns it on.

Depends on: misc: fastrpc: query the dsp capabilities during probe time.

Signed-off-by: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 246 +++++++++++++++++++++++++++++++++++++------------
 1 file changed, 185 insertions(+), 61 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 9b0a96384e77..92971f7d02e1 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -307,11 +307,20 @@ struct fastrpc_invoke_ctx {
 	struct fastrpc_channel_ctx *cctx;
 };
 
+/* What a session (CB) is used for */
+enum fastrpc_cb_role {
+	FASTRPC_CB_DEDICATED,	/* one process per CB, first free CB */
+	FASTRPC_CB_POOLED,	/* pooled CB, serves any request of the pooled session */
+};
+
 struct fastrpc_session_ctx {
+	/* NULL for the pooled session, which has no CB of its own */
 	struct device *dev;
 	int sid;
+	/* The CB is taken by a file (not used by the pooled CBs) */
 	bool used;
 	bool valid;
+	enum fastrpc_cb_role role;
 };
 
 struct fastrpc_soc_data {
@@ -355,6 +364,13 @@ struct fastrpc_channel_ctx {
 	char domain[8];
 	/* Allocates the client_id that identifies a file's PD to the DSP */
 	struct ida client_ida;
+	/*
+	 * Set once by the capability worker, before the device nodes are
+	 * registered, so no file exists yet when it changes.
+	 */
+	bool sid_pooling_active;
+	/* The pooled session that unsigned PDs share; it has no device of its own */
+	struct fastrpc_session_ctx pool_sess;
 };
 
 struct fastrpc_device {
@@ -378,6 +394,8 @@ struct fastrpc_user {
 	int client_id;
 	int pd;
 	bool is_secure_dev;
+	/* Set at create from the unsigned attribute; it selects the session */
+	bool is_unsigned_pd;
 	/* the session was bound before attach or create, and is kept when they fail */
 	bool sess_adopted;
 	/* Flags poll mode state */
@@ -422,13 +440,13 @@ static int fastrpc_session_required(struct fastrpc_user *fl)
  * session, and read here without it, so each helper reads it once.
  */
 
-/* Device to name in messages about @fl, which may have no session */
+/* Device to name in messages about @fl, which may have no session or a pooled one */
 static struct device *fastrpc_fl_dev(struct fastrpc_user *fl)
 {
 	struct fastrpc_session_ctx *sctx = READ_ONCE(fl->sctx);
 	struct rpmsg_device *rpdev;
 
-	if (sctx)
+	if (sctx && sctx->dev)
 		return sctx->dev;
 
 	rpdev = READ_ONCE(fl->cctx->rpdev);
@@ -436,12 +454,56 @@ static struct device *fastrpc_fl_dev(struct fastrpc_user *fl)
 	return rpdev ? &rpdev->dev : NULL;
 }
 
+/* True if @fl is on the pooled session */
+static bool fastrpc_fl_pooled(struct fastrpc_user *fl)
+{
+	struct fastrpc_session_ctx *sctx = READ_ONCE(fl->sctx);
+
+	return sctx == &fl->cctx->pool_sess;
+}
+
 /* True if buffers of @fl are mapped through an SMMU CB that has a SID */
 static bool fastrpc_fl_has_sid(struct fastrpc_user *fl)
 {
 	struct fastrpc_session_ctx *sctx = READ_ONCE(fl->sctx);
 
-	return sctx && sctx->sid;
+	return sctx && (sctx == &fl->cctx->pool_sess || sctx->sid);
+}
+
+/*
+ * Walk the CBs that may serve a request of @fl. @pos is the cursor and starts
+ * at 0.
+ *
+ * A file with a CB of its own has exactly one candidate. A file on the pooled
+ * session gets every pooled CB, starting from the first one of the pool, in
+ * index order, whatever the size of the request.
+ *
+ * Returns NULL when there is no further candidate.
+ */
+static struct fastrpc_session_ctx *fastrpc_fl_next_cb(struct fastrpc_user *fl,
+						      unsigned int *pos)
+{
+	struct fastrpc_channel_ctx *cctx = fl->cctx;
+	struct fastrpc_session_ctx *sctx = READ_ONCE(fl->sctx);
+	unsigned int i;
+
+	if (!sctx)
+		return NULL;
+
+	if (sctx != &cctx->pool_sess)
+		return (*pos)++ ? NULL : sctx;
+
+	for (i = *pos; i < cctx->sesscount; i++) {
+		struct fastrpc_session_ctx *sess = &cctx->session[i];
+
+		if (sess->role == FASTRPC_CB_POOLED && sess->valid) {
+			*pos = i + 1;
+			return sess;
+		}
+	}
+	*pos = cctx->sesscount;
+
+	return NULL;
 }
 
 static void fastrpc_free_map(struct kref *ref)
@@ -575,22 +637,34 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 	return 0;
 }
 
-static int fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
-			     u64 size, struct fastrpc_buf **obuf)
+/*
+ * Allocate a buffer that the DSP reaches through an SMMU CB. The CB comes from
+ * the file's session: its own CB, or the pooled CBs, tried one by one from the
+ * first pooled CB until one can place the request. If none can, the request
+ * fails with -ENOSPC.
+ */
+static int fastrpc_buf_alloc(struct fastrpc_user *fl, u64 size,
+			     struct fastrpc_buf **obuf)
 {
-	int ret;
-	struct fastrpc_buf *buf;
+	struct fastrpc_session_ctx *sess;
+	unsigned int pos = 0;
+	int ret = -EINVAL;
 
-	ret = __fastrpc_buf_alloc(fl, dev, size, obuf);
-	if (ret)
-		return ret;
+	while ((sess = fastrpc_fl_next_cb(fl, &pos))) {
+		ret = __fastrpc_buf_alloc(fl, sess->dev, size, obuf);
+		if (ret)
+			continue;
 
-	buf = *obuf;
+		if (sess->sid)
+			(*obuf)->dma_addr += fastrpc_sid_offset(fl->cctx, sess);
 
-	if (fl->sctx && fl->sctx->sid)
-		buf->dma_addr += fastrpc_sid_offset(fl->cctx, fl->sctx);
+		return 0;
+	}
 
-	return 0;
+	if (ret == -ENOMEM && fastrpc_fl_pooled(fl))
+		ret = -ENOSPC;
+
+	return ret;
 }
 
 static int fastrpc_remote_heap_alloc(struct fastrpc_user *fl, struct device *dev,
@@ -1005,23 +1079,15 @@ static const struct dma_buf_ops fastrpc_dma_buf_ops = {
 	.release = fastrpc_release,
 };
 
-static dma_addr_t fastrpc_compute_dma_addr(struct fastrpc_user *fl, dma_addr_t sg_dma_addr)
-{
-	return sg_dma_addr + fastrpc_sid_offset(fl->cctx, fl->sctx);
-}
-
 static int fastrpc_map_attach(struct fastrpc_user *fl, int fd,
 			      u64 len, u32 attr, struct fastrpc_map **ppmap, int mflags)
 {
-	struct fastrpc_session_ctx *sess = fl->sctx;
+	struct fastrpc_session_ctx *sess;
 	struct fastrpc_map *map = NULL;
-	struct sg_table *table;
+	struct sg_table *table = NULL;
 	struct scatterlist *sgl = NULL;
-	int err = 0, sgl_index = 0;
-
-	/* No session until the file attaches or creates a PD */
-	if (!sess)
-		return -EINVAL;
+	unsigned int pos = 0;
+	int err = -EINVAL, sgl_index = 0;
 
 	map = kzalloc_obj(*map);
 	if (!map)
@@ -1039,24 +1105,47 @@ static int fastrpc_map_attach(struct fastrpc_user *fl, int fd,
 		goto get_err;
 	}
 
-	map->attach = dma_buf_attach(map->buf, sess->dev);
-	if (IS_ERR(map->attach)) {
-		dev_err(sess->dev, "Failed to attach dmabuf\n");
-		err = PTR_ERR(map->attach);
-		goto attach_err;
-	}
+	/*
+	 * Map through the file's CB. A file on the pooled session may have
+	 * several candidate CBs: if one has no room (-ENOMEM) the next pooled
+	 * CB is tried, and when none can place the buffer the request fails
+	 * with -ENOSPC.
+	 */
+	while ((sess = fastrpc_fl_next_cb(fl, &pos))) {
+		map->attach = dma_buf_attach(map->buf, sess->dev);
+		/*
+		 * A failed attach says nothing about room in this CB, so it ends
+		 * the search. Only -ENOMEM from the mapping below, which is what a
+		 * full CB returns, moves on to the next CB.
+		 */
+		if (IS_ERR(map->attach)) {
+			dev_err(sess->dev, "Failed to attach dmabuf\n");
+			err = PTR_ERR(map->attach);
+			goto attach_err;
+		}
+
+		table = dma_buf_map_sgt_unlocked(map->attach, DMA_BIDIRECTIONAL);
+		if (!IS_ERR(table))
+			break;
 
-	table = dma_buf_map_sgt_unlocked(map->attach, DMA_BIDIRECTIONAL);
-	if (IS_ERR(table)) {
 		err = PTR_ERR(table);
-		goto map_err;
+		dma_buf_detach(map->buf, map->attach);
+		if (err != -ENOMEM)
+			goto attach_err;
+	}
+
+	if (!sess) {
+		if (err == -ENOMEM && fastrpc_fl_pooled(fl))
+			err = -ENOSPC;
+		goto attach_err;
 	}
 	map->table = table;
 
 	if (attr & FASTRPC_ATTR_SECUREMAP)
 		map->dma_addr = sg_phys(map->table->sgl);
 	else
-		map->dma_addr = fastrpc_compute_dma_addr(fl, sg_dma_address(map->table->sgl));
+		map->dma_addr = sg_dma_address(map->table->sgl) +
+					fastrpc_sid_offset(fl->cctx, sess);
 	for_each_sg(map->table->sgl, sgl, map->table->nents,
 		sgl_index)
 		map->size += sg_dma_len(sgl);
@@ -1097,8 +1186,6 @@ static int fastrpc_map_attach(struct fastrpc_user *fl, int fd,
 
 	return 0;
 
-map_err:
-	dma_buf_detach(map->buf, map->attach);
 attach_err:
 	dma_buf_put(map->buf);
 get_err:
@@ -1239,7 +1326,7 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 	ctx->msg_sz = pkt_size;
 
 	if (fastrpc_fl_has_sid(ctx->fl))
-		err = fastrpc_buf_alloc(ctx->fl, dev, pkt_size, &ctx->buf);
+		err = fastrpc_buf_alloc(ctx->fl, pkt_size, &ctx->buf);
 	else
 		err = fastrpc_remote_heap_alloc(ctx->fl, dev, pkt_size, &ctx->buf);
 	if (err)
@@ -1605,7 +1692,8 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 }
 
 /*
- * Take the first free CB, with cctx->lock held.
+ * Take the first free CB that is not pooled, with cctx->lock held. Without
+ * pooling every CB qualifies; with pooling these are the reserved ones.
  */
 static struct fastrpc_session_ctx *__fastrpc_session_alloc(struct fastrpc_channel_ctx *cctx)
 {
@@ -1614,7 +1702,8 @@ static struct fastrpc_session_ctx *__fastrpc_session_alloc(struct fastrpc_channe
 	for (i = 0; i < cctx->sesscount; i++) {
 		struct fastrpc_session_ctx *session = &cctx->session[i];
 
-		if (!session->used && session->valid) {
+		if (!session->used && session->valid &&
+		    session->role == FASTRPC_CB_DEDICATED) {
 			session->used = true;
 			return session;
 		}
@@ -1649,16 +1738,17 @@ static void fastrpc_session_free(struct fastrpc_channel_ctx *cctx,
 }
 
 /*
- * Give @fl its session, the first free CB, if it has none. A file that has a
- * session keeps it; a session is allocated once and never moved.
+ * Give @fl its session if it has none: the pooled session when @pooled, else
+ * the first free CB. A file that has a session keeps it; a session is
+ * allocated once and never moved.
  *
  * Returns 0 if it bound a session now, 1 if the file already had one, and
- * -EBUSY if every CB is taken.
+ * -EBUSY if no suitable session is available.
  */
-static int fastrpc_session_bind(struct fastrpc_user *fl)
+static int fastrpc_session_bind(struct fastrpc_user *fl, bool pooled)
 {
 	struct fastrpc_channel_ctx *cctx = fl->cctx;
-	struct fastrpc_session_ctx *session;
+	struct fastrpc_session_ctx *session = NULL;
 	unsigned long flags;
 	int err = 0;
 
@@ -1668,7 +1758,13 @@ static int fastrpc_session_bind(struct fastrpc_user *fl)
 		goto unlock;
 	}
 
-	session = __fastrpc_session_alloc(cctx);
+	if (pooled) {
+		if (cctx->sid_pooling_active)
+			session = &cctx->pool_sess;
+	} else {
+		session = __fastrpc_session_alloc(cctx);
+	}
+
 	if (!session) {
 		err = -EBUSY;
 		goto unlock;
@@ -1692,7 +1788,8 @@ static void fastrpc_session_unbind(struct fastrpc_user *fl)
 	spin_lock_irqsave(&cctx->lock, flags);
 	session = fl->sctx;
 	if (session) {
-		session->used = false;
+		if (session != &cctx->pool_sess)
+			session->used = false;
 		WRITE_ONCE(fl->sctx, NULL);
 	}
 	spin_unlock_irqrestore(&cctx->lock, flags);
@@ -1712,16 +1809,20 @@ static void fastrpc_session_unbind(struct fastrpc_user *fl)
  * The caller holds fl->mutex: attach and create decide the session and the
  * client_id of the file, so two of them on one file must not overlap.
  */
-static int fastrpc_client_init(struct fastrpc_user *fl)
+static int fastrpc_client_init(struct fastrpc_user *fl, bool pooled)
 {
 	int id, err;
 
 	lockdep_assert_held(&fl->mutex);
 
+	/* A call that needs a CB of its own must not find the pool */
+	if (!pooled && fastrpc_fl_pooled(fl))
+		return -EACCES;
+
 	if (fl->client_id)
 		return 0;
 
-	err = fastrpc_session_bind(fl);
+	err = fastrpc_session_bind(fl, pooled);
 	if (err < 0)
 		return err;
 
@@ -1829,7 +1930,8 @@ static int fastrpc_init_create_static_process(struct fastrpc_user *fl,
 		goto err;
 	}
 
-	err = fastrpc_client_init(fl);
+	/* Static PDs exist on the ADSP only: a CB of its own */
+	err = fastrpc_client_init(fl, false);
 	if (err) {
 		kfree(name);
 		goto err;
@@ -1941,7 +2043,26 @@ static int fastrpc_init_create_process(struct fastrpc_user *fl,
 		goto err;
 	}
 
-	err = fastrpc_client_init(fl);
+	/*
+	 * The unsigned attribute decides the session: an unsigned PD uses the
+	 * pooled CBs when pooling is active, a signed PD takes a CB of its own.
+	 * Without pooling both take the first free CB, as before.
+	 */
+	fl->is_unsigned_pd = unsigned_module;
+
+	/*
+	 * A signed PD must never run on the pooled session. Nothing binds the
+	 * pool before the PD type is known, so this should not happen; fail the
+	 * call instead of trying to move the file, as the buffers it may already
+	 * hold are mapped in a pooled CB.
+	 */
+	if (!fl->is_unsigned_pd && fastrpc_fl_pooled(fl)) {
+		err = -EACCES;
+		goto err;
+	}
+
+	err = fastrpc_client_init(fl, fl->cctx->sid_pooling_active &&
+				  fl->is_unsigned_pd);
 	if (err)
 		goto err;
 
@@ -1961,8 +2082,7 @@ static int fastrpc_init_create_process(struct fastrpc_user *fl,
 
 	memlen = ALIGN(max(INIT_FILELEN_MAX, (int)init.filelen * 4),
 		       1024 * 1024);
-	err = fastrpc_buf_alloc(fl, fl->sctx->dev, memlen,
-				&imem);
+	err = fastrpc_buf_alloc(fl, memlen, &imem);
 	if (err)
 		goto err_alloc;
 
@@ -2166,15 +2286,18 @@ static int fastrpc_dmabuf_alloc(struct fastrpc_user *fl, char __user *argp)
 
 	/*
 	 * This call can run on a file that has not attached or created a PD
-	 * (the library's rpcmem does it when no DMA heap is available), so
-	 * the file may have no session yet: give it one. It keeps it for
-	 * attach or create.
+	 * (the library's rpcmem does it when no DMA heap is available). The
+	 * type of the PD is not known yet, and a buffer allocated here stays
+	 * mapped in its CB until it is freed, so it must never land on the
+	 * pooled CBs, which unsigned PDs share: the file gets a CB of its own.
+	 * If all of them are taken this fails with -EBUSY, which is deliberate:
+	 * failing is safer than exposing the buffer.
 	 */
-	err = fastrpc_session_bind(fl);
+	err = fastrpc_session_bind(fl, false);
 	if (err < 0)
 		return err;
 
-	err = fastrpc_buf_alloc(fl, fl->sctx->dev, bp.size, &buf);
+	err = fastrpc_buf_alloc(fl, bp.size, &buf);
 	if (err)
 		return err;
 	exp_info.ops = &fastrpc_dma_buf_ops;
@@ -2212,7 +2335,7 @@ static int fastrpc_init_attach(struct fastrpc_user *fl, int pd)
 	int err;
 	u32 sc;
 
-	err = fastrpc_client_init(fl);
+	err = fastrpc_client_init(fl, false);
 	if (err)
 		return err;
 
@@ -2553,7 +2676,7 @@ static int fastrpc_req_mmap(struct fastrpc_user *fl, char __user *argp)
 		return -EINVAL;
 	}
 
-	err = fastrpc_buf_alloc(fl, dev, req.size, &buf);
+	err = fastrpc_buf_alloc(fl, req.size, &buf);
 
 	if (err) {
 		dev_err(dev, "failed to allocate buffer\n");
@@ -2869,6 +2992,7 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	sess->valid = true;
 	sess->dev = dev;
 	sess->sid = sid;
+	sess->role = FASTRPC_CB_DEDICATED;
 
 	if (cctx->domain_id == CDSP_DOMAIN_ID)
 		dma_bits = cctx->soc_data->dma_addr_bits_cdsp;

-- 
2.34.1

