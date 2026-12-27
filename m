Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FB2606A31F
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 04:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B80Ye9/i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYm3DmGW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B32F910E164;
	Sun, 27 Dec 2026 04:22:16 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68BDB10E164
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 04:22:05 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BR0k8Rr1642144
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 04:22:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=FFiMT4N5hQzXfzSB/095j4
 mzNzxn37QVGoI3SnIzjzo=; b=B80Ye9/i0lZWdgF2d859VqN/o4lkpTO7ZRK41u
 +Xy7lpnwVlburH1EgMmnoXFx7RsjnqRPMH/b/2PmYWgVJjIci2HLJw+a7AJ9LyyW
 lFMkkbJaA0an5doozdnZNAoeUTPWjFhWNOXg+62kHxBAjH0TU+9S0R6FT0DZy34y
 eCQNDRjp4aOvNAszrBnzaUIoA3zU3bbMYDGxQRWeUXJXthM6eOvj1XuOy6BahqN9
 r2nA142BFzs8ryZ+URwknYxibkd8/gpJXXdmY6G2gqN0k9O7QOR6nym6et5Qq53Q
 CnZLIoifogHpyZPQTqJHE/HtmUJkxnMSMqRLSqfo4+qmKVsg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfht0w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 04:22:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9528b562a8eso477984285a.3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 20:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798345323; x=1798950123;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FFiMT4N5hQzXfzSB/095j4mzNzxn37QVGoI3SnIzjzo=;
 b=dYm3DmGWrrPRbxBefoGGOfIcmbAny5m8swQ4avYGeVGOo29ssYhMCg3v9O+hpdSk9Q
 hx9yLQO+RunwhVufCL4r8fCJhYlss05Y6cmW63LiPirdue3fjhi5yFSO/qQi2ziTJ08l
 BZ+PJPQ2uAHS6FiV7nBgDnRO4BgJeIrgy/nJBISRhWl+Fufnd+zQ0OVUAxR1paDONS1s
 VkmOg4hozAI08fBfnC31opL1rSOQe9eUBbot8u1xKNjJyNHGshEbnEfpPzIz+PRdrNQJ
 cApGNX0zLzxpq1vhnhb1qxVNKr1sRu1QP5A6eIMG0rEIlr2Wx8PdXHdoe7sXD5dsuyFs
 pNjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798345323; x=1798950123;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FFiMT4N5hQzXfzSB/095j4mzNzxn37QVGoI3SnIzjzo=;
 b=aj/lctN+yf4IMMjA6b2pPWnmgoo+YUy1tOmt03IvexdT/IKBbzhDSFdkMo18YQ0tyg
 48IXkb66rYlS/mfCiiLaazc37s6cdR1cOgRnDb/hFq6DNbhjkqH70gtLejHrvfAWpif8
 C1XYhLrR60juCJyExCWYia4Fhh0HqXjPtYcQalEBuKm2Tf6WpdPBwSuEyOJopJ4qcQ23
 cs8MchmPlMiw2XL8Kr/znw5Sf9d4md7znWDaB8oqWLBvC+qZjR+cHX+3S3RBHgJ1YqUp
 DDkYQuV/Ol+O55U7Ld94K4Z+qoR6urxrk9zVamaQTErIEn175s/ZeuqX8Vb7BoIALyoQ
 hx7A==
X-Forwarded-Encrypted: i=1;
 AL+hErH7cCdl+Y6oR7YKdeYcsi6ChAFdmrfJ4pPB9r27Gu6lyvkx7dt+moAJwVmuRSyC1F8CV8Wy7xV4+2Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGKbocWtu2vi6OyBRbCiBSRhVALg1lCZMZBzDJ7b7pSuP47cQHK
 DyfPmW3gXnbRcZw6+ALJHFnZfXu6yLUTYLk/C4MuRnLiDE6iGoDljQ4VfD4vf8SIIiFJHVmaoce
 3Df1ZOwXuUO/OQtVbgjmvpfMrUDhHhwftuIBrQAHmSbuFVhnnVy4rRcgXAOriwZ7uigFECDc=
X-Gm-Gg: AZFdTZcysrK8UTTDbw6dQKcaXTDMmCxoTd0issr03VbNzDi4fFhqFq1NPCcrP1xWk0y
 B7/Fng6Kl5pRIFZkMClPmqGmb8Cvlex9rBdQxf0ZBVa4slwp9FZVd2NhxbDt9AbVIjTUogooyZh
 cafod9wTmdNcUYvumUnIkFVkn0WyH4bEecO5i6JbGr/WnlgefCX10NwCKUoOfjewbM3PqKS9flH
 4+hd8Wk3KaaxY6vtVZjPDJLggK9iE42G15IDSUsOPAqouoAnKZIAqWR2zy8XuuFcmL8oJVKOGLP
 vZ9Ez/T12nYUhy7sAxTLCY4YU+JVK2Sn/NETs6cUSndGREBhAJAL6WyRPuo1DGO7rBA4AAwC1fM
 KlvBIqIzkhOkndZLVLHU4/omz8Y6OFw+BQZ4entoMM9KiBwhTJVGZr/iqmpnIvxUxVZDYbn3X+J
 R+Kc/M77UN/2TucAFnKrtw81mvJFr0l7/CsBAzUADSb1pI/oRc2h2fdfplzGKbVb95wTcX3nEK
X-Received: by 2002:a05:620a:2981:b0:93a:11a4:223c with SMTP id
 af79cd13be357-9562983ebebmr2786954185a.9.1798345323113; 
 Sat, 26 Dec 2026 20:22:03 -0800 (PST)
X-Received: by 2002:a05:620a:2981:b0:93a:11a4:223c with SMTP id
 af79cd13be357-9562983ebebmr2786951685a.9.1798345322439; 
 Sat, 26 Dec 2026 20:22:02 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5d880b3fcsm1526297e87.40.2026.12.26.20.22.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 20:22:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 06:21:56 +0200
Subject: [PATCH v2] misc: fastrpc: Sync mapped buffers around invocations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-fix-fastrpc-v2-1-b30126789f57@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGOSMGsC/22NQQ6CMBBFr0JmbQltpIAr72FYlHYqNUKxA0RDu
 Lstbt1M8vL/f7MBYXBIcMk2CLg6cn6MIE4Z6F6Nd2TORAZRCMkFL5h1b2YVzWHSrLGNQlOVHZY
 FxMUUMMaH7db+mJbugXpOitToHc0+fI53K0+9/+aVM86kVFVt7LmudXP1RPlrUU/thyGPB9p93
 7+RoxawvwAAAA==
X-Change-ID: 20261210-fix-fastrpc-9f9aed75be50
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3598;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=w74dSkACajMBgLbKr4wxQACYounTvWNyuLcVdKOCYog=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMJJmA6wScZqyW71iuvXuTu3lCGJPQ/d832sgj
 6Nn7SDVKW+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCSZgAKCRCLPIo+Aiko
 1UkHB/9V7jhaf+eEfL7MGPtX6DpXeOmBViCnVsKTXVlmHAz4l12M6t11LmEKc1F5iU/DQpX1lzZ
 GPQHbxIakLIjuDGLwEv5OjqgKXIIISxI3J951S7MIjP3ycs9MbSyBNzesgce7E9UpmelW1mMTzB
 qNnqPZRNHecQMdPvb3eBpEudndzgARvgA49ZL9myu5UhMTwSrQRDZIZtBAXmi/ppf4WI0gpWk1D
 D83rD0Qg2MfnJJ3fWrWlDMW0Si30+UPZRe7QPupTsSyrTfdb2LaENX960SfNQz40jAQN41jkglO
 GTlftdPL7ck2cCV1HsPZtDpyCkmlS2WSpQHHby9t11XtrLOL
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxNyBTYWx0ZWRfXw4CiGiYkb8FW
 ld2nTUTd86+Jw8V646uGSap8kC5l+wQeLO4nVgF/P1cspCAeXS6Sw1CIgQFHyZktU1sfk+HNghO
 jYGx+SYE07WJewUVoUi9YmKsq2bQ+qRnkk1wkmqk4JAgD9lnsJl0KCVcrB1fcqvyA+lY4Al+6rX
 7ihdGbp//QgyHifC559cufinZerQGIrKPoZEHm1PgixgzMtWoe1AWHbRBQzhSOt1w3IrDJsNyKn
 xBDGrOC3JqOEop6/pjC4yq0dIoHFbXhfYwZoYdVWJFkhi5x/GsqZF9GGQKXi3SkHeosYtVklvPr
 wX1AoN8Ix/fP8KFKL3TjxUqdrDRuLgdCy6328qivTuN8FuxP/CPiJ5AaCA7feGEk/aW10VSut+e
 qJMBY3OWJov9boXJ/MlFYLQcHVUupaSBGdYH51brj91j/TnuzB0FdGsBd/nFoPSrYKU7xIiAjLh
 TonnJd5ybTYkmZsJE9w==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b30926c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=mYBcOEGJ3oNIty_88I0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 9rb1Y3-szaXNiWgEuwZ6jMO55N0P3yqE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxNyBTYWx0ZWRfXzSAP2z/m/TBC
 DqfbdCEDC710TZFf4Mgko90rh/mCyhP47BT/ELQHZACDyA88kb24M6WWewCo1O1mkQXIhnpq6ws
 OzVr1kI/CgkGjaSsKWbtlJ6V1l10cgo=
X-Proofpoint-ORIG-GUID: 9rb1Y3-szaXNiWgEuwZ6jMO55N0P3yqE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270017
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

Buffers passed to the DSP as dma-buf fds are mapped once and the mapping
is cached in fl->maps for later invocations, but nothing ever performs
cache maintenance on them again. On SoCs where the context banks are not
cache-coherent (e.g. QRB4210) the DSP reads stale memory for input
buffers and the CPU reads stale cache lines for output buffers. With
cached system heap buffers this corrupts the reverse-RPC traffic of the
default listener: requests arrive with garbage lengths and file
descriptors, and the sensors PD fails to load its configuration.

Marking the context banks dma-coherent is not an option there, as the
DSP does not snoop CPU caches: with it set the ADSP stops answering
process attach requests.

Let the exporter do the maintenance through the dma-buf CPU access
calls: hand the mapped buffers to the device before sending the
invocation and take the output buffers back once the DSP has replied.
Secure mappings are owned by the DSP and are left alone. There is no
partial variant of these calls, so the whole buffer is synced even if
the argument only covers part of it.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Sync through dma_buf_{end,begin}_cpu_access() instead of the DMA API on
  the imported table (Sashiko)
- Sync the outputs before copying the inline ones back (Sashiko)
- Skip the output sync after -EPIPE (Sashiko)
- Link to v1: https://patch.msgid.link/20261210-fix-fastrpc-v1-1-66a78df488c9@oss.qualcomm.com
---
 drivers/misc/fastrpc.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d75..42a3f731fa24 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -1157,6 +1157,32 @@ static struct fastrpc_phy_page *fastrpc_phy_page_start(struct fastrpc_invoke_buf
 	return (struct fastrpc_phy_page *)(&buf[len]);
 }
 
+static int fastrpc_sync_maps(struct fastrpc_invoke_ctx *ctx, bool for_device)
+{
+	int inbufs = REMOTE_SCALARS_INBUFS(ctx->sc);
+	int i, err;
+
+	for (i = 0; i < ctx->nbufs; i++) {
+		struct fastrpc_map *map = ctx->maps[i];
+
+		if (!map || (map->attr & FASTRPC_ATTR_SECUREMAP) ||
+		    !ctx->args[i].length)
+			continue;
+
+		if (for_device)
+			err = dma_buf_end_cpu_access(map->buf, i < inbufs ?
+						     DMA_TO_DEVICE : DMA_BIDIRECTIONAL);
+		else if (i >= inbufs)
+			err = dma_buf_begin_cpu_access(map->buf, DMA_FROM_DEVICE);
+		else
+			continue;
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
 static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 {
 	struct device *dev = ctx->fl->sctx->dev;
@@ -1293,6 +1319,8 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 		rpra[i].dma.offset = (u64) ctx->args[i].ptr;
 	}
 
+	err = fastrpc_sync_maps(ctx, true);
+
 bail:
 	if (err)
 		dev_err(dev, "Error: get invoke args failed:%d\n", err);
@@ -1312,6 +1340,12 @@ static int fastrpc_put_args(struct fastrpc_invoke_ctx *ctx,
 
 	inbufs = REMOTE_SCALARS_INBUFS(ctx->sc);
 
+	if (ctx->retval != -EPIPE) {
+		ret = fastrpc_sync_maps(ctx, false);
+		if (ret)
+			goto cleanup_fdlist;
+	}
+
 	for (i = inbufs; i < ctx->nbufs; ++i) {
 		if (!ctx->maps[i]) {
 			void *src = (void *)(uintptr_t)rpra[i].buf.pv;

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-fix-fastrpc-9f9aed75be50

Best regards,
--  
With best wishes
Dmitry

