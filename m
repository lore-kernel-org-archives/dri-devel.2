Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A45606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekkH3Edg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KhNNq+DI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0848B10E20B;
	Mon, 30 Nov 2026 03:53:26 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 086A510E20B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:53:14 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU0kc5b216779
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5
 wLwRqXtk=; b=ekkH3EdgV8jy4rd6VekMLKsq4Jt02Gu8nvRi9l6MUnrBcS8Ce+S
 TswQ7O1b8OTW5rywxLZYZLLdgi6hDiXCgBYTXRSFMLBtQ1HTEoc8T7H4DeuKnmUV
 CrwTPoySjiZLI3ZrRfNAAL5cZe3c8XKj5684U7WuWhcb8wH36S3Hryiqm4vDxE1k
 Y3IxwuUPOXDs69cyuh+JS7qExsJKwezL9+wXs6sEr00hU2fB6Yk2gERC/ZoDYtZP
 93JJyEUYm848hX/35NaXQsaCHrJTzWMmISnkGo6XZ0ThM3VGlC42ngrS1dXeYSVi
 jP8yCeTP3wq72/6ndp0NJwDhvUcEvwwYHwQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89cb6t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:53:14 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b49dd1e77cso6265702a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 19:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796010793; x=1796615593;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5wLwRqXtk=;
 b=KhNNq+DIKhQfMqHOE1ZPMLUpwPGUgmbDCKhAxWtLzZnBPHzn45EGR79UgjzWTrxHHb
 8MF7Ow1W74tJt8VvD8HK/cPPHunH5Fjo20dgQqf2rxaw/D/LODnXVjZYAc8ULZM3tyrn
 JN7y5CmnByCZyxZiMpFqdbgv37EnpbiCiMUhT00psi0LfkNZeSKD4skTNLgZUBqir649
 sJqHwLWfK/6+T9SzPr7i6fVlGtbphMid5RPFsCV/LR3mw2PYy+BhnKMKlteemjffmgwY
 hqqzZ+TqT3Fjt+EDDkkVT4iBzt07yfNkska8bWXGiNvQ3fSaRKCmPX7oLTOjkkl5l1U9
 7mhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796010793; x=1796615593;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5wLwRqXtk=;
 b=Y/Zrj82PENqdYEQ8iY390bjwGdMOdahbVm3cyokQcrXxDbE61KB12M4obORoypaVfv
 Z/ZDxzVqdkTRSP+0TIZ9sSUqVuHbLVhDk9w2/MEJdwdDuiajchX+UzKsHiqqrP9pj74y
 HUAw1pUb4x40M0VMJnV54IiICG4gTi16GbKrldLGyqrGO4k6O67SNr7Bf2umHC+QEInX
 fqiNIsEft0LLNINjUhzFzSGyKLPdB1RJMtxcsP7jDq1Fy7OcQLhKgpy7x8FSp1UGLE9O
 zCtBuC+44DE+AGMsEAkiTtAh+M67Dh7wdNyYdbQiBBpt3N2BqTjWxEZh9QgTyN7D5OG4
 EAVg==
X-Forwarded-Encrypted: i=1;
 AL+hErFMJ0raDbCPVBj/XWBH4g3bOwDQvESXc7JAm3/DhK2U1Mpar9DbzAB7eOprBEGnwWvJMzvFFYQgfZ4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Fjz7ePjMtC5CVCQpy8BqCXddKeKHtcePa3i6fnjm8Q3Op/asi
 e7frbi3B52k5RMCU1ioQHsNfhm9M53OXNcnSsHc4I9xZjMWSgE3lpH/JhBfuUaUtJg1gdvgRW+J
 blTYTmPRFAx3suEo3pfqJplWOTx3RUeJZHi5oHn835MrWOZtPa2TaSVRHHRWX5Qpf8LZ8ua8=
X-Gm-Gg: AZFdTZc7gnUCBwUZkpGbXm4vW6ECk9sxUMcvj3juBmtGHl0iJRm4P8/Iky2uMTMAy+M
 JchFX+/TzeKixyVNDNaTYng8ueET83/T+QYuzfnTEDW8KGMGlmyVlLOebUp7ktu/E0SuE0py57n
 l9oDpnSPMMbdiJTC+RHNwB5FzP+JI05w0tFxSIHLk+7Vk7ofoR617TP/qtJdaxe3pgCh7abYyjo
 6/jpcxwWI3qO+B7+qJ7IAgTbCEF2SNx9ASHDq1ywly9bPbwKfgvX1hhtf2tgRQu9B+AeDnj1zm3
 mwQF/K7U+J0C6sa+Z4NS/Sb9A494l4dU8tVFBlkZCdm612x3Qfevoog7rSgcq1l7k6VLiRG3PFt
 Qg3nGYdrLgN9JHB9BYS8q2RHO2XYi3sFurxefLNIIPJoswfTzOUmYLLJBdS/zQnQrRWODjq9pLd
 aO5Qq/THTM3SFra043FtwEWSwWan4k1UfJlUq9
X-Received: by 2002:a17:90b:2701:b0:3b4:1bf1:9873 with SMTP id
 98e67ed59e1d1-3b41c8dd1b8mr30709124a91.19.1796010793579; 
 Sun, 29 Nov 2026 19:53:13 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3b4:1bf1:9873 with SMTP id
 98e67ed59e1d1-3b41c8dd1b8mr30709104a91.19.1796010793099; 
 Sun, 29 Nov 2026 19:53:13 -0800 (PST)
Received: from ap-kernel-sh04-lnx.qualcomm.com (i-global052.qualcomm.com.
 [199.106.103.52]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b776a14sm23430972a91.2.2026.11.29.19.53.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:53:12 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] misc: fastrpc: fix self-deadlock in fastrpc_notify_users()
Date: Mon, 30 Nov 2026 11:52:46 +0800
Message-ID: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 0BkqrdhOKDeg72lO-6KZyfprDVSDs1LN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxNSBTYWx0ZWRfXwCMQ/Wyb/6QT
 6Zd3iyKXaCW9mLD6gH4iJir37sfWACqrQDp6UqLQdjx1cQMjhJ7nP74pjG4JBcoBsUD0S4M/hFP
 SXLU5WtvZ4kcoYrL6ZyhnxcKFVNA5Pc=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0cf32a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=NKB5VaQWgBQ8oi6KwrwA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxNSBTYWx0ZWRfX04O3nIZH6HVP
 N6VZbFVNxTiXtp8/xPAiC5KM/dGOdYsB8pxWBXT4zv0S8olwXikLQJUKAFFdpE6wDOUhL8YI3Ha
 J9IzmfgcZ5xZMBEuPUpHt50xntUUCQFhc0nCaO77aWHErKh53rcehcGf3p3D0HVnlX3DOPbvKUG
 UzKvvB1fvo8iww6Hu2ZcrFC/6KYoRYJr5DUeRdg0R7Yhaz2zM4BHejQF6ydQ9jhSaCXYICInuUO
 uquV2DmXuNBY8faS72cVWQnOrAgyCJm9Q8zAhG2Hn5OLdnJk0G1tFyS/ahItsTmk+h2ZOeO1bWP
 FRh6xXCK5e0J4a7DDmCALjq39A25HDCjPiIbqqVrhzIeVz2JWIwhZ69pvkmLcjh5+HNUAmDkMlF
 sTn2P/8KVItDuuszZBW2dw4igrkWZkXKAO0l33E/jP5oXjJhUZXWGQAgddpKt0MaRDyWk4ZCobr
 HNpiPW//D8vTRaytMlQ==
X-Proofpoint-GUID: 0BkqrdhOKDeg72lO-6KZyfprDVSDs1LN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300015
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fastrpc_notify_users() holds user->lock while it walks the pending and
interrupted lists, and calls fastrpc_context_schedule_put_work() for
each context. That helper takes ctx->fl->lock, which is the same lock,
so the CPU spins on a lock it already holds. Since the caller,
fastrpc_rpmsg_remove(), also holds cctx->lock with interrupts disabled,
the CPU is stuck with IRQs off. Any invoker woken by the preceding
complete() then spins on fl->lock as well.

This is hit on every remoteproc stop of a DSP with an active fastrpc
user, e.g. on Nord Ride:

  echo stop > /sys/class/remoteproc/remoteproc1/state
  rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
  ...
  Call trace:
   queued_spin_lock_slowpath+0x248/0x340 (P)
   fastrpc_internal_invoke+0xa8c/0x13e0 [fastrpc]
   fastrpc_device_ioctl+0x6e8/0x10c0 [fastrpc]

Add __fastrpc_context_schedule_put_work() for callers that already
hold fl->lock, and use it in fastrpc_notify_users().

Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 5375847d8c9a..be183e55faa1 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -661,18 +661,24 @@ static void fastrpc_context_put_wq(struct work_struct *work)
 	fastrpc_context_put(ctx);
 }
 
+/* Caller must hold ctx->fl->lock. */
+static void __fastrpc_context_schedule_put_work(struct fastrpc_invoke_ctx *ctx)
+{
+	lockdep_assert_held(&ctx->fl->lock);
+
+	if (ctx->put_work_scheduled)
+		return;
+
+	ctx->put_work_scheduled = true;
+	schedule_work(&ctx->put_work);
+}
+
 /* Schedules put_work at most once per ctx; racing callers may both try. */
 static void fastrpc_context_schedule_put_work(struct fastrpc_invoke_ctx *ctx)
 {
-	bool do_schedule;
-
 	spin_lock(&ctx->fl->lock);
-	do_schedule = !ctx->put_work_scheduled;
-	ctx->put_work_scheduled = true;
+	__fastrpc_context_schedule_put_work(ctx);
 	spin_unlock(&ctx->fl->lock);
-
-	if (do_schedule)
-		schedule_work(&ctx->put_work);
 }
 
 /* References held by ctx are left intact; only list membership changes. */
@@ -2808,7 +2814,7 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 	list_for_each_entry(ctx, &user->pending, node) {
 		ctx->retval = -EPIPE;
 		complete(&ctx->work);
-		fastrpc_context_schedule_put_work(ctx);
+		__fastrpc_context_schedule_put_work(ctx);
 	}
 	/*
 	 * Invoker ref for a parked context is released by fastrpc_user_free()
@@ -2817,7 +2823,7 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 	list_for_each_entry(ctx, &user->interrupted, node) {
 		ctx->retval = -EPIPE;
 		complete(&ctx->work);
-		fastrpc_context_schedule_put_work(ctx);
+		__fastrpc_context_schedule_put_work(ctx);
 	}
 	spin_unlock(&user->lock);
 }
-- 
2.43.0

