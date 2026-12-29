Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F0C606A684
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olafiKr0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B82410E647;
	Tue, 29 Dec 2026 12:42:14 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6628A10E647
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 12:42:08 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bf379eea15so11324185e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 04:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798548126; x=1799152926; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=e9uARgoK6iE7XSyRmQMWQEmSpZJtCxOdXLQgtXOM7/o=;
 b=olafiKr0XseueHLFPcLuwMYleqGtE8iMDh3Ns1kgqZlxdJ5Ac0g5qXp+S0OYnzS8w5
 I3rosLEFHMsFGhfzGNykvn+A/hfWHFnw7BkrsFC2LHUZk1iVHUP94S+4uyxZVtHitBXP
 KYmREbu4h1Mv5wrjlzp8dQec1HxFm9JSQHqtmNA78xUk7s4+qWiptKGlNZH6H5JMA5FN
 5zkW540aylLADt7EV3HXu7GnEALS+dHVg617P7j91espIgZMtesyO6zAB5HUzGHQ/FEz
 RndnSh9XlkH+ToJtZpCHnKlWy0L+ltFMkYta/5WGOARwXy+bfc+TTHdcLmVipgVR2/Oe
 X+OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798548126; x=1799152926;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e9uARgoK6iE7XSyRmQMWQEmSpZJtCxOdXLQgtXOM7/o=;
 b=xcpFcSm+NF44jH8rvtfbzIBPNCPxex+pPVrHu7cZb6u1WxaRGcgiETsvUEyWnsHKTB
 82AAknBM9rvQfIfJlqW5Od5LojKyUe6mWMRUcDCCWyrxTcIZeAhmk0zBtdYLCXAM3Qhj
 j1F+1EpXvQLr6znvDafKWCvxtgV3CfFC0Gq9trd/I58voGyNEhqnrzU1Vlifa2kmyYCS
 Pvwmb9IfUG9NSM/fOUVNna5NhdNs60Y4DpD8ZCAyXOlDquOTtCHQ5LpIRE+mrtMgyZAg
 +mrsLP7HJCsFeSSJlhBHSddir5fWR8XXJg+pr6Trj9I+qxte4n+6xPh//vQFRaqkBcIE
 s8ZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEtnuRBWk4g0WO3Rb0CUXahAzr9kuEC1ABr2nyWazui3H5LAOGuG3rtop7vP38HyblwFYFyCSzKMLo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEbXt5m7YuPvKuFEPK2kwCzdvUHfaiSzaXhwKLVf31k1mZCuvET
 dCM/Xf3Dn59d5+BhFe28ugoxnOaZpMhA6psU53I4jOR4hkFb0rE3BgQu
X-Gm-Gg: AZFdTZcVVYvTCG9pTVMOBJcs6GQ1w/1Cit3MFxXAwjPG8lZbgkBIarJHdv80s3aFX36
 IXHQL6MN1/f++9VnSmD+QmHr0M0xf0+DjjjUbrhQDArzpabCXJgdU4wfSXRKb7wVAIjoVeAybKb
 fOnobMF0MFLIZ2yL8/LPLMHcCv1xxVnDpTXto8OnfrrocHkM3yGLi3vUCTFfpVyuVWr4DIRNhaY
 SQ6IfPOtWeLf3ohbxPO1s/cM+Tad2zGwy5jRXTcA7BR99Y+OpBgP/CVt75yuGVhxV83eWeuBqxN
 31WrLABQ3+OkghSPrpMV9Sgk9/F4T5jdQehFyOvvMkFIa0o4SZd+sLItp8C0+UQBlb4Q7NqNAbd
 z/kEoT1sUq6vZrj7oGY5vpSwlji+MdtqIbPtimrbjoP/cNCb7/VS/MLc5jeCCy9Y9GToAK3jNW1
 wzdzERsp0/i80HYaOIe/85/ARHfN7blDBMaXptwi0uXmj/d67khhlWOocvA/6X55NTAsUVwAyhc
 aLmbdAZAVSv66HGdzJCKRc409cw8fZ0bzA/Dr2rggZp/UcqZh56C3fSkJdhLR2/HbI0zYaysaA0
 sZzIWaK9uBMwOiaJKQ4puNErSZU/bBGR7LaizdmOKB9ZIHZgI9DWEjPVok/vyCaIUwL36C3HlWh
 eG1EnsTi0I3sGNJ40qMReBtqVsfyytSxxkg==
X-Received: by 2002:a05:600c:3110:b0:4bf:3cb3:c8e9 with SMTP id
 5b1f17b1804b1-4bf3cc1a675mr47965545e9.11.1798548126458; 
 Tue, 29 Dec 2026 04:42:06 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm466849505e9.2.2026.12.29.04.42.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 04:42:06 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>
Subject: [PATCH v2 0/2] drm/amdgpu: fix PTEs for GDS/GWS/OA and doorbell BOs
Date: Tue, 29 Dec 2026 13:40:40 +0100
Message-ID: <20261229124042.63203-1-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With a GDS, GWS, OA or doorbell BO mapped, an unprivileged process with
access to the render node can read and write VRAM of other processes,
and in some configurations system memory too. I have a reproducer and
can send it and the details off-list.

I tested this on an RX 6900 XT passed through to a VM. With the patches
GPU accesses through the GDS and the doorbell mapping fault, and radv's
primitives generated query, which uses a GDS BO on this card, still
works. For GWS and OA I only checked that the PTEs are no longer valid.

Changes in v2:
- 2/2: also drop AMDGPU_PL_DOORBELL from the system check. The test
  above was done with v1, this change is only build tested.

v1: https://lore.kernel.org/all/20261227190710.877490-1-gyula.sbk@gmail.com/

Gyula Sebok (2):
  drm/amdgpu: don't set the valid bit for GDS/GWS/OA PTEs
  drm/amdgpu: don't set the valid bit for doorbell PTEs

 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

-- 
2.56.1

