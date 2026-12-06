Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC343606A335
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BhQtwoth
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A35710E379;
	Sun,  6 Dec 2026 08:31:49 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6905110E8B8
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:31:42 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-38747f42472so3818363eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796545902; x=1797150702; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Jcz01ibZ4/PPxBgIgynbDMQZlpbrDPnsP6Cez7K3Gec=;
 b=BhQtwothOA9XvRs7QnwyVN7bPamDbIrS5URTwHl/Vdnx5BX2DzujPZLrWKeWDmdDKh
 LlTZ1ljA1/tKyUwMpuJxZdjRhrBsZL1blpJqedkn+LdempK4tmIJ2nBTTcUF+C0erfY6
 igWmWWantEI95EU+9yE0xL9f+dDyhdFntE3pFdXpZNtsJF6vITd1G7sl9On0bkr1bFx0
 TacH8qQ7vPMPAunr5ZueBQ3ji/7qOZXMWCTMyw+Yn4z5KtXGpLpvznJGCEPgRpjRIsYN
 A3bqECrfiJPmBa3fj4smhXglm0nIqiqXX67fGsv3Y947UXFN06n3b3Q6qXrcbMNcVdQ6
 xb+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796545902; x=1797150702;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Jcz01ibZ4/PPxBgIgynbDMQZlpbrDPnsP6Cez7K3Gec=;
 b=MQAjTJMtYmxhQ0A8Y6DmRWZI3iQihb75Jb9uvUNeCunm+4SUb/KOfgh/XIBtBw7it9
 /lv5un/dvSvAh6arUns9Pvc4rq+ofv9DO7rJroQL6fHqKjHz/zDAaj4Q2muYjwX9n9V4
 BdQzlrMpCiCXdqRkHaPfvKJzahIRgjncc4b3swx1SFNtAk6ljcTp+DO5fYqZzo6paRP4
 UzIeulptB/bmx3+AX7JqOqyAuj4CGhqd6mMWZVBhIH575eqYxkB9+ZoGEiVhH3nBNw2n
 sd4EKoqR8cXFbcQv+CXBeThuqTueXQHx+8ojNOXtk2ww1vF/RwatU5IMVZudQp0X6KVM
 6fPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHUoneH73gWG06dPt/n0SSt6M5M6Mj+e0auZPKyDojWE8LgUgHG/iYteXq8Rj8SAfkXWKi6ltA/bXY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEqbNENicbBUE4FoWYZ6T4LD433tFG6T4lh1DYr7/ToCVQHU83a
 GlWfBH/iOCC2lYJMYRhzBg/MGQlcTG9rA5Sxre8Eu+MOtEVpEVVS0csb
X-Gm-Gg: AZFdTZdQegz43Aq+KcM/dvPZV9OsY4vZe8VHAmfJ62EuI/v6WvpgcC5vr6x4Ta0WFCi
 mGCySYTl1HUoN9RxzwjEMgpqlzSHvFy7JQC6DS4V4+SrQYlWrp8TimNA7Ls/OFNWSSdwyuGWNtw
 Px/UQEBySzIiyngeHkwbHXGJgHLZnAa0E4muIbuKh1a8Jf9LbGfxYUn31QYWAmTKobKko7aQZO0
 6hgw/22SqemBkVBeQju3ZIgybfVPwVdSl2MbJgymlbddN+SUz+PYGfa9NV7dbfDcOk9DNu/Y66Z
 Cyz9OAzy3Vfi156GxxzcHWH6+bd9SJVdfmU9Qod7DUXQ8AYLef2BpxIugZ2YCqCBFEcp3U3PRgS
 03uJs88YHgv4Vn7/iUsuMFMPpO6jL5eVsroFB9AH5oLtOzfxzzHuMEdA1IQzNiGvUvNTCAEp36p
 XTUdBiZR6Uear3XqxwHBRuN1lJslwFQALeIWJ7dotTzZcs9Hiq30o5aOFDibzNZ59YvcQ+DhVtS
 +gmj0uQNDWl+Smmuj4VyZSxM7jrJXBVjHzxgaE7bmSeVPaNK6rrcngXcMVXhawn8pxCh6bsYHOF
 cX78443a1dbDzVIyvPbiNnz9DmtFvQLzr3v/gRc66xpG3r/SB4kDRD1YF7U=
X-Received: by 2002:a05:7300:ce8f:b0:384:df31:6a07 with SMTP id
 5a478bee46e88-387521d41a6mr7175685eec.30.1796545901514; 
 Sun, 06 Dec 2026 00:31:41 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875226fa94sm26304932eec.29.2026.12.06.00.31.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:31:41 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v2 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 05:31:32 -0300
Message-ID: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
References: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of guarding against crtc_clock == 0 in
nv50_disp_atomic_commit_tail() (v1), v2 reads back the actual hardware
head timings and pixel clock via a new NVIF_HEAD_V0_STATE method during
probe so inherited firmware heads start with valid mode and vblank
state (tested on GF108).

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 45 +++++++++++++++++++
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 13 ++++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 17 +++++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 24 ++++++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 25 +++++++++++
 5 files changed, 124 insertions(+)

-- 
2.56.1

