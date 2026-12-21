Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0D7606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhrNOOLY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F67E10E1C4;
	Mon, 21 Dec 2026 04:44:17 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1B1410E0EA
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:44:10 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-389c0b3ede3so212188eec.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 20:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797828250; x=1798433050; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iaBMZauC6ilBThBIFPbxCgWagXWKyiOVTJYVDrggDPo=;
 b=uhrNOOLYsfCYZuBi/xMlG/O/BrvErsKqQCfQXZBC4lxeTN/NL/khEef7mXSzlDi8TL
 0nTZYOQaLzNfnG8l4SJ2hlDTK5jAc3GPFZcKnaCPx/cNl6ce0rkT86shNz+fp3ha14ES
 CMYhQeoVh7swExMux9YLQarhaTxez/PK655whvYfOWPt2tIMBrMdlv7TleppLXulbSqd
 09lUi3HgCOdInFWr9t3aCbwuoZKejM6LiEGnfZOAqNE38lKly/grTo+ZCtChVMMyrHUA
 u/QSYGow+DBApIuJJdZwtrAYOvQlF8byZGF2Bc8jYduPVbr7ETgrJvp2rtQQo7gxSzgL
 B8Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797828250; x=1798433050;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iaBMZauC6ilBThBIFPbxCgWagXWKyiOVTJYVDrggDPo=;
 b=rneN/8ubE2Fcyuq0yGS7rxA1TUph5rI8mKdRRrgo39JQZUt6BPLLT4rs8UngvA/3oL
 SxxRNMAotuXw/L6d0aUZ2MfZWNt3N+SdVkgbM8DLtKWsh59J+MFrZQxmX9JTI+kQlKtA
 9GyRimn1pKMNXdSYLo0oBC63jhUd0gExaRyYIXajBysGc+7h0RnVcFqAOWg5pToibqza
 62oHco9VkAxYakExV52UlMRS37FvfAZtjqu3dLvUab4cW8RdwX7qfyTK/iG6i8RPHyWo
 YqINiNGCAKA2OJ8PkO5rt0zhgVpNfRIS5fkdQS9q+K0XTEs8e20GJtR3hcE5T4ve6fWL
 m4uA==
X-Forwarded-Encrypted: i=1;
 AL+hErGvn3DkOG9hQ/F1v/7s5t0VbadZsJudH8Am3w1EoGFPxXYoY772oPJYxFU2P8z/zZCBk+Z2rnkR7OA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHAti/O+FFrGgCbaH1at/aOOFKbJyQxUjrAhhUTEjIQB7+8e/Ex
 zS6Z/fOfSmEIuU3kDHZFIVW9UEJ2UOq0lAk6cdwmJkc5Xy/YwxIx7H5Z
X-Gm-Gg: AZFdTZfzjvKJhfOv3AuBTWbKam6GcMhpOVrmcix1BslhagJrI6R9KpVPUZfzK9L2U1G
 03vo9c+QgjUk+WIN34FhffieWYW4Eier/o3C7wggNtyqVGwbzB0wBlbudzgsym7W4LEt/cpkc99
 v61Gn3ofzUA0WFIG6283sWVVdyzTnWeqs42ubSTzga4Uij3/p+TcwPyEShQvy82NTAqUXL9grQt
 OQdfxFjJQ2a+BVDBCCo0JvUgZrcyiS1M66ffHYB+ieBplWSYTToqcsTW+opkxMETAqn29pPZoyl
 3KO5x3JPocYfMR9OXopXNP9MNRMRI+hQVUA54RFbuNxczcmDvNOkbbunt+/TPc+9CPFWKIHzr9z
 Fz5gVBKD/gITOuIBEHQIAC3mZSSoRCNWjVI7WUY6Dv6Mi/fJiTqxxHaKCGeY4qxguGc95SGdlMn
 fdr3s4cqApbBrIQD9XvKv5jKyTacwMbY56KotBXu57pJGjkjVgwifYKWFHJTAZj7afgSEKJf2nG
 /Di5a0ODJOd7nm9WWMdgsjqK/tsS3EI2CWtQ8J3ZlA16nJB2rSPLlrk1vQT0Q4q6jmhVKjnGH9m
 kebLRRFvceM0hcdF41cHCr+QJ56xbCf3c1yW403jXWkYuA==
X-Received: by 2002:a05:693c:a793:20b0:38a:5f28:e6ad with SMTP id
 5a478bee46e88-38a99f9712fmr8359759eec.1.1797828250170; 
 Sun, 20 Dec 2026 20:44:10 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3375b8sm20884439eec.11.2026.12.20.20.44.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:44:09 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] drm/lima: fix crashes and overflow in error task dump
Date: Mon, 21 Dec 2026 12:44:04 +0800
Message-ID: <20261221044404.1858030-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for lima_sched_build_error_task_list(): patch 1 stops it from
dereferencing the (NULL) scheduler entity, patch 2 fixes an integer
overflow in the dump size calculation.

Changes in v4:
- Patch 1: move pname and pid from lima_ctx to lima_vm as suggested by
  Qiang Yu, avoiding per-task submission overhead and the
  lima_ctx_create() initialization race.
- Patch 2: use u64 for task_size and mem_size and drop the
  dev->dump.size check (Qiang Yu), keeping a single INT_MAX bound at
  the kvmalloc() call site for arm32 size_t truncation and arm64
  kvmalloc() WARN.

Changes in v3:
- Patch 2: compute the size in u64 and use a single INT_MAX bound
  instead of several check_add_overflow() calls.

Compile-tested drivers/gpu/drm/lima/ (x86_64 gcc and arm clang, W=1);
not tested on Mali hardware.

Li Sheng (2):
  drm/lima: fix NULL entity dereference in error task dump
  drm/lima: fix integer overflow in error task dump

 drivers/gpu/drm/lima/lima_ctx.c   |  4 ----
 drivers/gpu/drm/lima/lima_ctx.h   |  5 -----
 drivers/gpu/drm/lima/lima_sched.c | 24 ++++++++++--------------
 drivers/gpu/drm/lima/lima_vm.c    |  4 ++++
 drivers/gpu/drm/lima/lima_vm.h    |  5 +++++
 5 files changed, 19 insertions(+), 23 deletions(-)


base-commit: 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df
-- 
2.56.1
