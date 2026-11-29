Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3502606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMummxc2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6335610F0BF;
	Mon, 30 Nov 2026 15:13:07 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F9EF10E16F
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 10:47:55 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so81170845e9.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 02:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795949274; x=1796554074; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=feG89iBHqn4vEGVkaWia700k6TUfC3QeFFCdIzcfItE=;
 b=EMummxc27GxdUS4yd9P+3Su+w5bpR+F58QLT/HiSr2h9oKCjcArdMVp5oIgL6TiOXZ
 UYjIgxZwGiv6ZjCeiabcPGy+2slOI0520234LgiokugtCe24qyNVuaRL/9FLwPWOMC/a
 ImOPZYEICv5Hxs5MS9Gr0zakLOG8LPFpzX14sqqggN9N/va9rOffyM77ZDtfCSFarZJS
 lre538H87p5bDPznsGdLXyotMPVotHnhsJnusqNS+yPVLyrto0dLNFRJ+SMPOFErWSsM
 v8RngVF+rAW7phrS3TwgHiXBJ7x4R5L75f/MCUgIMvvSMHTXRoImTkz7X8pRnP/gTrkB
 NguQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795949274; x=1796554074;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=feG89iBHqn4vEGVkaWia700k6TUfC3QeFFCdIzcfItE=;
 b=YHCrhh1hBmdSz1KQQgdKeUk30NY0/RVkG4E6q2hfGICm4RpCxc3PgXCOypK6iDFK95
 vYNFdvHSHffdidry/qVWzsSr3QuaehlDB9FxBmY2TljxVNmbejoma25hbxB2hRcInjbs
 6SfVIMS/dfSF8KTmLgBEDapGeeYCyUrzAZImYmu+MQOhnZk4tU3YUgCYLJYm8yyqNl/2
 4VWbborfFJWhBd8bd4SgkkEgPRHYhSSk8+le7mUrmDtzfYUobT7ch4HqMYO35MAHhB9p
 fohjsUCBHET+A84LXU8rn3EmRu0Eu3wcc3iZ5wHVw4cXVrtcHnUBEUcdvFqbQD3ON+RB
 249w==
X-Forwarded-Encrypted: i=1;
 AL+hErGvY3GjNSt+IP2k0pG9D00TczW8PB6HU3r02VkNkHddk1jMGDOg18SF4s8O11IG9853z51FiNL13CI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+0AGiXHGt1wRyulNluoTEPJffLuXkszCuxZMBt6TwFuAkgvoG6
 foTjQcXg3y4TZlbzojwjduI6Xmx1cUusrieM0NiPDo8xJVw8quqqQG7r
X-Gm-Gg: AZFdTZctAs1rg++KT8PtoiukYVLEdpKkPp6jsh0XS6/Nnw4siLD1XJJQjaOhC0a1sPP
 aKFcE+9UNkceIXchgceUSfxqHS5010MNSvh9uGArl3AA3GCK9w6TilnyNlWcUhf6hbF440H26yT
 LRscGwWZWAMNy6PVIxzJKOdf02lN1CFDmQrtgVcH+VdYM0vYRPuTXua+w1V03LICEHOQ1Q7Seop
 pC6H2kAPQDiUeOqdxqoF05hEVfCkcdT28ar0vvf1RjTRRi6kootvP/X/URCZce81pJ0ZCsMLzo5
 hXSTbQND+JIMWys629BeTor+Gxinp1f4zs5VFBVMlb4E/J1BJphAMDF9IjPoIx2jM0eZCm3sjLJ
 LsXPGCZr1TEbRVSJluLRoQVV/BSHyknbNk77xDIHyXO4wZX/7KkzM4wZLMm841dZSX8c5K3jA28
 37YURUrnSjTEoh37osxIdldW3jNGG2ZeOIM0yq5OcC5NMd2GC8m4lLSxAHmoFivyrJeEKWofpbz
 9SryJkVYyM16Va01fu24hz6GyQJA9cNutXTHZrg4obhiAUaOEfdHbICJXhp1KIq3xNg1q+Kilgi
 c+VvpiZDAlVYucRxAQ5om+mFEspoSZvzwF66DNhZTP5jJlfUT6bDh8FglEoSk3RiiYdtkhm3wzk
 /lVE57lx2e+CE0R6NitmLa5RWq9iBTcx1+R6opXhA40qCbMOQpo/o/Bvt0ycmkjdt3vvo+fXa
X-Received: by 2002:a05:600c:3b1d:b0:4bb:6991:2330 with SMTP id
 5b1f17b1804b1-4bb8881a890mr622690555e9.22.1795949273714; 
 Sun, 29 Nov 2026 02:47:53 -0800 (PST)
Received: from DESKTOP-0KSTGNI.localdomain ([156.213.214.110])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm941716655e9.10.2026.11.29.02.47.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 02:47:53 -0800 (PST)
From: Temitope obabi <obabitemitope765@gmail.com>
To: thierry.reding@kernel.org,
	mperttunen@nvidia.com
Cc: airlied@gmail.com, simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org,
 rostedt@goodmis.org, obabitemitope765@gmail.com
Subject: Re: [PATCH] gpu: host1x: Remove unused host1x_channel_release
 tracepoint
Date: Sun, 29 Nov 2026 12:46:42 +0200
Message-ID: <20261129104642.611-1-obabitemitope765@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114162006.3673-1-obabitemitope765@gmail.com>
References: <20261114162006.3673-1-obabitemitope765@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

A gentle ping on this patch. It removes the host1x_channel_release
tracepoint, which has no callers. Please let me know if you would like
any changes.

Thanks.
