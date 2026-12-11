Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95316606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=DjhDGxKT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16731113460;
	Fri, 11 Dec 2026 14:39:36 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC2BE113461
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=gkd+9EVJR8Gz2FDMZNJCouRb7HZ6hyP2yQDJT0hs1E8=; t=1796999969; x=2112359969; 
 b=DjhDGxKTdGQllEjILNFnRTA396TZIDYpLirSFbA75fkTvU2SZEqgIjYP58MIuiPLIvZGLfxvjke
 S7r/n4kT/xHI1pazdGFMw4PiSftmjMC42AAAcxoLhakl1zdxChK4WsadUuekDxyBJWogIL7KJ12jW
 sVTwoHnJfUJRMhoMR+zb6N9QdFUDGZ/ebw/AAnUhbskLS+zNDng57QvzS5JTPjJa4RHRKZFIJ1X/x
 27r+OG7ocPlD+Mw1Y9r9sshrRoKEhzYBgyFWFGr0yq8ALacwohueoCwKDj5A5uFiX8LnN1siyCAof
 voP0tM2uScVduHuNgBIEQYLrU0p4kET9cEVw==;
Received: from [179.105.94.163] (helo=prince)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <mcanal@igalia.com>) id 1xc1mQ-00000004tWW-2Bdf;
 Fri, 11 Dec 2026 15:39:27 +0100
From: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
To: Iago Toral <itoral@igalia.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Melissa Wen <mwen@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Nicolas Saenz Julienne <nsaenz@kernel.org>,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Cc: kernel-dev@igalia.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH v2 0/2] drm/v3d: Remove V3D 3.3 and 4.1 support
Date: Fri, 11 Dec 2026 11:37:28 -0300
Message-ID: <179699984568.825179.1450448219110236371.b4-ty@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205-v3d-remove-33-41-v2-0-b87873c45c88@igalia.com>
References: <20261205-v3d-remove-33-41-v2-0-b87873c45c88@igalia.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 05 Dec 2026 12:21:42 -0300, Maíra Canal wrote:
> V3D 3.3 (BCM7268) and V3D 4.1 (BCM7278) were deprecated in v7.3 by commit
> 7ffcc4fffb45 ("drm/v3d: Deprecate V3D 3.3 and 4.1 support"), following
> Mesa dropping support for them in 2024 [1]. The deprecation warning asked
> users to report on dri-devel and no one has so far. This series removes
> support for both V3D versions.
> 
> Patch 1 removes support for V3D 3.3 and 4.1 from the driver.
> 
> [...]

Applied, thanks!

[1/2] drm/v3d: Remove V3D 3.3 and 4.1 support
      commit: 8b7e90ad00139a5dc886335bc463d7962425d746
[2/2] dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278
      commit: a2ed11ba63f14b369c5d52b524e83a796338218f

Best regards,
- Maíra
