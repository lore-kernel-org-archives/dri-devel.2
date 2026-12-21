Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0865B606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amPs7vFN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6133A10E0A9;
	Mon, 21 Dec 2026 16:08:52 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42F9910E1FC
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:08:46 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4ee2f54783bso1923605f8f.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797869325; x=1798474125; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PS3fZUXah7dPojuPkmfvMZwdxGgpNlDHq8dBZXGrLUg=;
 b=amPs7vFNqtLoygqJmnk5q3bdkwjw3Vbp5dOomSA4D2sabGAraeWR8uU1qDAg+kOlB2
 jMcWyGR/4rGPEEViyolU/bhz+TIetaaCe1ZXG7balxVcsmZ+Fhl1J/6DAcfSUxllQ9jw
 FSPWbtHOrz5S75MYkw84Gk/lInJgf2FQs6CU28u6y4r1FFqNhzuLAubh7WWPztP9+KIK
 RgxyduGNPYyqWnYSAlsiywT1hjiO8SryaciIkafB2s0/ffcmgWpZoui+/trjx93B/VsL
 ZBxa3r83Nw0/htru1rGFO+ggmKnOzk4tT8s6B7c5eagWt6dIsFCNP+Oa1BfhtPLcX3xg
 oRQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797869325; x=1798474125;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PS3fZUXah7dPojuPkmfvMZwdxGgpNlDHq8dBZXGrLUg=;
 b=SsfI9PVpM7GG0dLmxbGLGr59BDKe/h6cJkTViNp8U11053qrw1DquB7TRIHmcfuj3T
 oiHzmHYT5gc/9ZtnyOochk6szT887a9msQKPyn4lE2tlLO1whlYxEezbLTGDIYjInIEK
 q0XyeQ9TDfK0IERyquGD/q9Zjj5UkwUYON5HPr0tPGE5hADa54G+lt0skzS0zKXvusVN
 DebiyUbx4zV9gonV2gc+R/x2FfkWBWB3/gOXTavB0WSJaVw+Q8sfaic43LPdmDawVVMW
 MCBeA5NCO2B0Ng7aKa9ukp0j46NxbkrvLXXIvI0Xxls14UQEQPMnuUUTwQdxNdEGRdos
 RZrQ==
X-Gm-Message-State: AB4q+uEcvtWMr1FJgJtK0OTqZuFE8d1ZFPWNpGywHXSRDJOcw4xXhd6g
 OJp+P/C3m9A3mffx1TSdccQHe+sJdpYY2CgNCygo6WnyizSjYBXiRf7i
X-Gm-Gg: AZFdTZefC6/wMTdTtBCsVkgBciKGwH6BCgWBY7yTJZmn6pOfDb+b+MC49tFnmKIMcye
 oZlqm6VuOXIIQgS/WQ3gFGuvtGJPv97NKFyGN2zkoTj8BHTPORVDxVDsEA5fKEm5DuTYyBpmeKG
 4lNdvOHgdZlJPUCPrDcMaXh1AAKZqRdSL2GgPpLwL6+vV/mDgbNx6/bd9K9gGWTNwMKLi3sKCrY
 h5bIHTteTyHOHh0gw1uzK5ingBU1kg+FYJzq1gCuUM7UZyBtOHD/yucOejUY3LeZrjePyCQ7smj
 9GGawV1xb81rxJZIqOjyZ3KKWls6mGPKdIlB0Aq8U9hEXjxtT6+VTaYJbmZWv2x5rR6yAB2p35i
 SGC9XfW4pwbyekG67eW/w1/fAps+d5KSlOsh9iOleiD0Lj+PrRK3FcjgWA+0J3U/biF66FF+KYI
 45aR/AGHL1sDaBzY3y7Vf+yXHhJzAhCqNpKu/HGCMT22bpDMdFNP02ovOdtaIKgIxLV6Ztz+7ah
 J03n8PeG022kYhRga4ZQle1RnEsodhv16IkLgKjUuCo/DixoNwdXyi2CIcLEHp5oJc5GoD0OZgH
 HCD1ljOm7EBAYkHEubDmBaLiGPffonRpR+riCra5bb9oTQqqjvdT
X-Received: by 2002:a05:6000:2c05:b0:4ef:eef7:b6c2 with SMTP id
 ffacd0b85a97d-4efeef7ba53mr4352653f8f.39.1797869324154; 
 Mon, 21 Dec 2026 08:08:44 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efce5163f6sm8849762f8f.46.2026.12.21.08.08.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:08:43 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>
Cc: dri-devel@lists.freedesktop.org
Subject: drm-tip: manual fixup for duplicate amdgpu_vm_flush_entities in
 drm-next merge
Date: Mon, 21 Dec 2026 17:08:37 +0100
Message-ID: <20261221160837.344498-1-oaroraetimis@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex,

A manual fixup for a silent conflict in the drm-tip overall/drm-next
merge was added to drm-rerere.

The overall/drm-next merge produces amdgpu_vm_flush_entities() twice in
drivers/gpu/drm/amd/amdgpu/amdgpu_device.c: 1d54c8ddb6669 in drm-fixes
is a cherry pick of cf687ae9c658a in drm-next.

Fixup: drm-rerere fixups/drm-next.patch, commit e27eb9765707.
New drm-tip manifest: a61d928afb0f.
