Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C671606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LrihEDmE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE5A110EA31;
	Sun, 27 Dec 2026 17:53:29 +0000 (UTC)
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B35C610E1DC
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 17:30:48 +0000 (UTC)
Received: by mail-dy2-f9.google.com with SMTP id
 5a478bee46e88-33e5ae86ff2so826940eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 09:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798219848; x=1798824648; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+b8kU3pur4GeoXdRGJY7eXleY+bGWLAREZyC6RtYVhQ=;
 b=LrihEDmEC31znPcStk1fms/71QuCaxPASjNxNxqdnuZ9nMI9FiNETJk86UVOzM26ST
 iDvofIbI8J7n5QA5pC/3EofOD0KkeFODQW0itQjdE9fIuylKzEs8dFuFP0iTqUP2N0tj
 9aHozqvnkjlxASRKdNa+g5nr90IsTDlGCdYxdG77Cww2XCFejIhJy18oEH3M6VcHAE3p
 Alz39Y3rQy86I0Bwwjwdla3CekJBdiBEOQI1NnHfrq/+ZgQgfsLin1I/hBqWU7RYbAWx
 fq5+nKEW5zbAXNsN47JYCSXwW1dySsKRETKfUF19Ui+2fd3gjgIbXzUrx8QG/L+CyvDa
 QXRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798219848; x=1798824648;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+b8kU3pur4GeoXdRGJY7eXleY+bGWLAREZyC6RtYVhQ=;
 b=dvlEym50IEQ+0lJwokJRABRAHxpO8UBwOuKfKCeh/J3U6EZjTx/+FvgHjeG+rGu0sK
 eKS60Pa+pXRE4vN5Bu9rSWGKlyQ574HEJVkjHc0Vif9rxwq5QEf4QGVUuh+55psrP7Ll
 KgLH71VvU1k2q+/TaCI75rmO5YeG8dJTl71Te6NWh3S9JZSjuqBUixF86vUigNZXndfY
 +utaLqXGFpRr1ElSDE+sE50mpR8hIws9jBVYJuWC9abXErYcnxqttutQJg3ZopvI9/d9
 uahbqdfh4RREh1TyqUDFdFsvm3K7eyA+vPNIpTqqejKZ5ht7+gIBJ/ZRuDSOtuzR9rB5
 /LUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH3Hd4ANBN3Jn+Dzjw7fiOOzqZbHSVYhkUDFKCpIAis/Q/FK6/9jDjSR/maJArCLU8L1mJMHrtDM6s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHY0yO6QCj1HbUuQKB4DxewkOMtJawV8152knSs+GG6VvcRSOZN
 S81P/gTBsqZtK0OzgFq8QURRbMScY6MvVrOoR6Yk9Fv1CoX99sWbU4Hr
X-Gm-Gg: AZFdTZdcRo6val9zQENK3WRD7+a4Kb4o/ObhIERD+K9qauwsfeCwCg5o2lsE5ko9Zkp
 gMzHAh1ksjyFSXccLNQNy9i1mFVjI+9DQqwDxaiathmNUSosLPZIVaNz/IQ0mpeohZMkRykd9sG
 /pTB9b3d3BGXh/GEI4UrRxVyX6nl8ViT0V6gOMOeUnA05F2rPMYIhaHwBavRkUat5Uon2AZtDBU
 7+elQK4b5U3qTKCX+h1nS8cyF3rmWR/MlSamVs9FxZQ4cFXZb9bZeQxWt1HgEFMF/PHhwNBEaF3
 GSFvm/yIjaBhFrElqsG5mAEXVsjb6Z1vYL4mtusEwwX/I7LkuTo51RNI7Ufp27AoL2olTwERSs2
 eyWdF2qHAtYprX8EsKctQPbwSA2iC6fDG8Q9N9AYXQtZfArxObIm3drHf3RPHi/JettbdIshlF1
 XiuoZOtDOmnMcEhcxiyoUCzv+py26wdMQuJzQd6SFqyzldWHh6Fb56gmiQQOWv6K6zlO0P7SxV3
 kNzhhymczel0jWZS3SJCt63Ncudoi6Rur+CY46mdX37OMgMC07rY9eKu7wvtuadCE6gqX/3vNJm
 JyK0MM+0x2Zkzg1057lUDrE+4Tbw8O/GA+uRCOm4N93gzILz97U2
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id
 5a478bee46e88-38d09cbf4admr12966379eec.16.1798219847903; 
 Fri, 25 Dec 2026 09:30:47 -0800 (PST)
Received: from linux-x0rzavi ([2407:cb00:200:a800:ccd5:d0d1:aa32:5b35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm16692345eec.27.2026.12.25.09.30.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:30:47 -0800 (PST)
From: Avishek Sen <x0rzavi@gmail.com>
To: amd-gfx@lists.freedesktop.org, harry.wentland@amd.com, sunpeng.li@amd.com
Cc: siqueira@igalia.com, alexander.deucher@amd.com, christian.koenig@amd.com,
 airlied@gmail.com, simona@ffwll.ch, mwen@igalia.com,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 3/4] drm/amd/display: Program changed color state on DCN1
 without a full update
Date: Fri, 25 Dec 2026 23:00:12 +0530
Message-ID: <20261225173013.11377-4-x0rzavi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225173013.11377-1-x0rzavi@gmail.com>
References: <20261225173013.11377-1-x0rzavi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:52:27 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dcn10_program_pipe() only programs the output transfer function, the
input CSC and the gamut remap on a full update. That works because with
enable_legacy_fast_update, DC promotes changes to them to full updates.

To be able to turn that off, check the update flags for them as well, like
dcn20_program_pipe() does.

No functional change intended while enable_legacy_fast_update is set.

Assisted-by: Claude Code
Signed-off-by: Avishek Sen <x0rzavi@gmail.com>
---
 .../gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c  | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
index cac132ab5..c4962171e 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
@@ -3125,7 +3125,9 @@ static void dcn10_update_dchubp_dpp(
 	size.surface_size = pipe_ctx->plane_res.scl_data.viewport;
 
 	if (plane_state->update_bits.full_update ||
-		plane_state->update_bits.bpp_change)
+		plane_state->update_bits.bpp_change ||
+		plane_state->update_bits.input_csc_change ||
+		plane_state->update_bits.coeff_reduction_change)
 		dcn10_update_dpp(dpp, plane_state);
 
 	if (plane_state->update_bits.full_update ||
@@ -3172,7 +3174,8 @@ static void dcn10_update_dchubp_dpp(
 			dc->hwss.set_cursor_sdr_white_level(pipe_ctx);
 	}
 
-	if (plane_state->update_bits.full_update) {
+	if (plane_state->update_bits.full_update ||
+		plane_state->update_bits.gamut_remap_change) {
 		/*gamut remap*/
 		hwss_program_gamut_remap(pipe_ctx);
 
@@ -3313,12 +3316,13 @@ void dcn10_program_pipe(
 		hwss_set_input_transfer_func(dc, pipe_ctx);
 
 	/* dcn10_translate_regamma_to_hw_format takes 750us to finish
-	 * only do gamma programming for full update.
+	 * only do gamma programming for full update or when it changed.
 	 * TODO: This can be further optimized/cleaned up
 	 * Always call this for now since it does memcmp inside before
 	 * doing heavy calculation and programming
 	 */
-	if (pipe_ctx->plane_state->update_bits.full_update)
+	if (pipe_ctx->plane_state->update_bits.full_update ||
+			pipe_ctx->stream->update_flags.bits.out_tf)
 		hwss_set_output_transfer_func(dc, pipe_ctx);
 }
 
-- 
2.98.0

