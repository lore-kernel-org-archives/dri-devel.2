Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD69606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLEw2Sus
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D90D10ECC5;
	Thu, 10 Dec 2026 16:13:48 +0000 (UTC)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD52F10ECC5
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:13:41 +0000 (UTC)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b315dd057bso12609147b3.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796919221; x=1797524021; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=U6pbW1KJje92lr/kXI+nEKBmwZCjPaFzKMzlJW1T9jo=;
 b=fLEw2SusxbAe1LKLEjlvn4Dhs9/h3vgH2yIiaxloRT4DsWYVuyI2OdDEubWDzNNfvZ
 8tBs6kG5RF613KHxBP4m4a2A/ZKSrK/93HMSMi0OHX6EueYOVez/fl18mf/wlnnD+Luj
 orebZYrW40zzmKaBFRnHmbfxO88drf7Ts+OSbFBdZESJ+evlIJEa1UVgQt0LltywEQWw
 s4ajOinc3DDWOKzFm1Nl3vJ3RkGm4mh7wji8msiIrC7ZUdgu49mdkqKUZTT4h6vgpZ/L
 C/Q2x2lMYbyZPeN4wKtYxom9YtP0ra4uyglUoW+KQa5oXrInsBL7pFm9evTGeNoZAwt6
 464g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919221; x=1797524021;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=U6pbW1KJje92lr/kXI+nEKBmwZCjPaFzKMzlJW1T9jo=;
 b=h6xAtWHXdeq833ckAjRjPQrlw8chK0wzWuqGDAHEGtIZ3S9BU6SQlegeRk61y+I5aj
 +JKSCACa249BZPnWHBF3wZpvGhOqrlGJoS1hTWQ2l/J8kS7k5I2pxSaQvIjZHkoLOESE
 IoRmdpshS81rpGfTVkKcucaGueC/wj4/SPKMn7f4pMZXzl95jVPXJ48MpYy1HLcRNZVu
 WyesCgSJzH9j2+WvkSg2k8dO55H1lSlAESYBANQUvRF+RJJNWOBceqDp9HHfv4Yg4czY
 9Bgo51ox3AmoW7Zk0YSM+LlzoQjnOtqchVu9LFTrSaZ2idLjTwYmol4M/0y7VSl+E8t2
 ZuFw==
X-Forwarded-Encrypted: i=1;
 AL+hErFYBmg3a6fNeIA1dhxIAclh6J0UWPS6VPF7wwdzuC6IiWom+C/Nu8XbP1cgsyH8Bd4OU75E5Kz2nLE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/XSI8ds+4iIV3vvMyRdADuBuXDTOi3P753D92UON6fxtjKj2H/
 ae5CJqsCnPazvX3dmumyAFBx2Z0XtzDi4sef1UMP4b2bvJIVAR9hauJo
X-Gm-Gg: AZFdTZfDePVr4YaPcQA7s/hbMQuhNQcdc71b+d3INaeX/JYA/rZaewNUCw9Duw2SuA1
 gJW2sZeOTHa90O6RXUkQl9ZGNkT3XCHmzqjl+iGr7PMYXjRCpKw1WV+Q5ZEDJcdyULoD56tCZeO
 OAYMxHW15bhMBW6nP/pYAoggcFJIQVAIEm1YfvxB5GGDBx6hvGlIHh16KDLNWbIWqCVyDfmt0Jj
 n03KVgIGLzeYCA7NVaEl4XtN8a8JlfDkDojCfRHi/dJ2oOpGtBnGJ+o9ioMSZA52UNpSs6HoQzn
 zK3IIfylf4sT9UGieCzmuy9T0vv1OeNQ8AocWZ8YDnPYII580KNFClljdMqakKase5wG7x07ib0
 gBWURCU3v9U5wLwDEm2Y8vVqXJHx/Z5TZWrcZ8RZZ2w3jpbnYL4KPC5VFbODRUOsAmh8i3e7/ae
 0soKD23/H4xx7/4wkv9zJmthuFbnQ0jVXx3eF4zNcQ4UeflcsJzy3TKNNKqjLscoCheKBc+STVA
 qHT6/WRdTTovheF0NMlCrkeHkvzUFKyVn8RBUNJ/yv7TJ5O1KjIw6+zetdie6m69YwDsHfTXJtG
 1ZuZeq7QTUSn5f02aq0hyOHywAFVtxtkJ5wgnOih8MtcFdTyVvW94xZWrLUpTXYBMBOvIbp4w3p
 zvZdxl9TjDZAWv4WwvBkvKcThgZDdCoF8B1bx9JK/sA==
X-Received: by 2002:a05:690c:e682:20b0:8b3:22e5:f539 with SMTP id
 00721157ae682-8b735abf396mr22543187b3.40.1796919220739; 
 Thu, 10 Dec 2026 08:13:40 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7364e9da9sm26389037b3.2.2026.12.10.08.13.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:13:39 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v2 0/2] drm/amdgpu: devcoredump and reset fixes
Date: Thu, 10 Dec 2026 11:13:38 -0500
Message-Id: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOQQ6CMBBFr0K6drQdFMWV9zAsSjtAE0tJCw2Gc
 HcLxqWbSV5+3v+zsEDeUGD3bGGeognG9QnwkDHVyb4lMDoxQ46FEOIG0up2mEBTVM6TnuwAjZk
 pAM8bnp9RKy6RJX3wtAfJflaJaxkIai971W2Fqeekvf319TSPm9WZMDr/3v+JYnO/0+n8n44CO
 FzKpkCUWF6L8tFaaV5H5Syr1nX9ANpxIX7mAAAA
X-Change-ID: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1932; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=cOGzbCN+807Rw3H/uNTqk+Xn+zVVzmXa/c5Bqcsubl8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlzm/yaRY9YPvs/BeH5XGGKXtF3i75xKD7YZ06s9RzL
 gXt3aeaOj6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOYaBlFGhlv+FSmT4v
 bnBO+XWPD29eyAepFXnHdLuU7Kla6o/cvX94iRYZ+KyUT399wvpxu/rt2/svTEtsRwd2ETj3JXl
 qQMC8YtrAA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two small fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, clobbering abo->kmap, and dumping
uninitialized memory for an IB address that isn't dword aligned.

Patch 2 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Changes in v2:
- Drop "drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers", which
  Alex applied.
- Patch 1: skip IBs that aren't dword aligned and zero the IB buffer,
  since amdgpu_device_vram_access() can fail without reporting it and
  the uninitialized buffer was dumped (Sashiko).
- Patch 2: gfx_v11_0_cp_resume() also runs after a reset, so unmap its
  temporary gfx ring through MES directly instead of through
  amdgpu_gfx_disable_kgq(), which now skips the unmap during a reset
  and left the ring on an HQD meant for user queues (Sashiko).
- Add Pierre-Eric's Acked-by, which was given for v1.
- Link to v1: https://lore.kernel.org/r/20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com

---
Matt Turner (2):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 79 +++++++++++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |  8 +++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           | 12 +++-
 3 files changed, 75 insertions(+), 24 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

