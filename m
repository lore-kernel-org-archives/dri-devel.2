Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6402A606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SWer5xfm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C816810E807;
	Thu,  3 Dec 2026 17:28:07 +0000 (UTC)
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com
 [209.85.161.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1CF6112A76
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 17:28:00 +0000 (UTC)
Received: by mail-oo1-f70.google.com with SMTP id
 006d021491bc7-71ade13044aso15184452eaf.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 09:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796318880; x=1796923680;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7wDp5SxykF4UpOJsyXuIG7LSPBqX5HHuvN3tmX1cEcw=;
 b=SWer5xfmBo0hpDdM10OglvE1ngUl4wb6ay8Ah2VCawkTG1dYNuBRd+d6c4ygYLuS35
 +UVXhowb634I6mThkUiU9GvUd5FV96AuYBFLreK6KsowJq9Bp0fP+BfsYxEHI/Zj9nqs
 8l45UbJ33LMakBQRI56kv0fuMq3PEWPsNmK7JnNAM2oL16MPuq4aIOXO6kGnFQKegiVr
 BMi1gqie6ELwt7i7jHUK9BDvS1t4yTUhkg+qO3kT6enfQyuqhi//LuwQnDPqreNVdHU2
 v+LMesY/7jFA5+Zikdg8pfPh7+CBZak7TJPpOiQPpZ4/uh6RFcq21chXQoVCu7/HFcqB
 UETA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318880; x=1796923680;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7wDp5SxykF4UpOJsyXuIG7LSPBqX5HHuvN3tmX1cEcw=;
 b=e5MMEkkBUzSiPVSMbLnP42MZDNc9NbLPklfmvvTLrDXdzFAkBzlZkfslFOiUXWsWIv
 8Yt8o0pWPw5tLWY4nFDVenEiHSreHQ/iYbBMjgw6NEPETouUOP9BEvw5CHcnNDBVcHnI
 F05qRVMSV5SeMx1N2iAMQxTq7RolV2G/J+8ntKla7fxZiEUKcC/6F36VQJGh1l0He9VY
 Mri2FFaxWWFK3wzKKAACCR79jn6fCwJRi8nFjIfPoMwWUsiJReOIUnDb1U+Fc8tfGuHv
 5dLQjrWDPkeKMcj64Ii3Kw3npJ6OrWO2VDax/X17bRUkjvHumHRVhAJBLVzINe2TTsdL
 bsZw==
X-Forwarded-Encrypted: i=1;
 AL+hErHxXaXySHNLEtue1ztrDCEdsXXCGH5/cfPaMjh3jcR/R6pWH7NsKCG9rUx95EcD8QuUEOmYqwThLh8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8qVaE+RgTZ5DTcf2nZpOAS041CmN8snNNZiMqhagv3CFi/Pc7E
 14KYBFcdMBL/vGxi1RI/gECdP+iWPgDUGqASFJ+a/sC+bBxQ/KHSH0T2yxSYwa6AWkQv1huHxd+
 IKRi5z5F53Q==
X-Received: from oabms27.prod.google.com
 ([2002:a05:6870:6b9b:b0:49d:e3f5:f8fa])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c2cf:10b0:71a:f0cc:94e1
 with SMTP id 006d021491bc7-71b3960c59emr26502429eaf.83.1796318879885; Thu, 03
 Dec 2026 09:27:59 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:42 -0800
In-Reply-To: <20261203172742.470932-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203172742.470932-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203172742.470932-4-irogers@google.com>
Subject: [PATCH v2 3/3] drm/nouveau/kms: Initialize primary_crc for RG CRC
 capture on GB20x
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>,
 Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In crcca7d_set_src(), selecting the "rg" CRC source passes
NV50_CRC_SOURCE_TYPE_RG, hitting the default case without initializing
primary_crc before packing it into HEAD_SET_CRC_CONTROL's PRIMARY_CRC
field.

Initialize primary_crc to NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_NONE
in the default branch, matching crcc37d_set_src() where RG CRC capture
leaves PRIMARY_CRC set to NONE.

Found via Clang -Wconditional-uninitialized on an x86_64 allyesconfig
build; Gemini helped verify the crcc37d_set_src() counterpart and draft
the patch and commit message. Verified by building
drivers/gpu/drm/nouveau/dispnv50/crcca7d.o with LLVM=1 W=1 (-Werror) and
-Wconditional-uninitialized; not runtime-tested on NVIDIA Blackwell
(GB20x) hardware.

Fixes: 6cc6e08d4542 ("drm/nouveau/kms: add support for GB20x")
Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Unchanged from v1 patch 2/2; carried Reviewed-by from Lyude Paul.
    
    v1: https://lore.kernel.org/r/8b8db80fa775d701fc94bf9e4aa4b0cc577febf3.1795106937.git.irogers@google.com

 drivers/gpu/drm/nouveau/dispnv50/crcca7d.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c b/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
index 912f59aebe87..02db81e5c8a3 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
@@ -65,6 +65,7 @@ crcca7d_set_src(struct nv50_head *head, int or, enum nv50_crc_source_type source
 		primary_crc = NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_SF;
 		break;
 	default:
+		primary_crc = NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_NONE;
 		break;
 	}
 
-- 
2.56.1.911.g883d8bcb20-goog

