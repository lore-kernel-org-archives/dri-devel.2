Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510C3606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wv2UBzNL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84C2310FBDC;
	Tue,  8 Dec 2026 15:43:48 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 473A910E234
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 09:29:07 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-49a357e48a2so179188f8f.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 01:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796549346; x=1797154146; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
 b=Wv2UBzNLP4SdOiUEO3r/b0N75ghU9nggjJNRNlcbJX8ZCNBX+cAl+oML9uacf8SV2r
 hWMOGi107l/CNQBZD5mHeDLH856eDaU3ud+2twTh2Qw2pfzXZXFXN9tqT9pc8ayjoDXE
 tnVbLPLPcdhCrarzh/3PqVoI/L/ER6k6SkRtil4fHK/0gVO3n+qtSq6oPcXt1LL5okAq
 c/hNcOYrBJTdRHmYkCrb2fPjeAIGWWPcJu13m05XaABKYg/ZGN2GaelEQR8UwP81b0Ue
 GAQ4MThFTvzpf+R2scgFInq2r25vGALNjZ3DyGKrrTy5k7qmj63sLCD3FNoVNIZHltBj
 2otQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796549346; x=1797154146;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
 b=TFnoezgt3zd7V9DWp6ATYPwrD9t5v/xM7xxbQIcXp919rrHg7WAvIhbJOtkdqaLEgR
 5qdiA/udiiNFjTnaI52st3xtI/nwUontEBwV26SImfiCyugyrM3ESBeecEw3LPUEO+8r
 rCX+fd1p4YA+fph2juPpLMkTmon1XLAN/XGQ1G1n8yaiWzgKi12ITJAYekIIiy3JwDQg
 3ZcfHL2kjBjzrhNREMFzLWnghuHDZGFZ95234+pLa9h8PaPa7Y6fKrhcgM7IAA+Pl+Wl
 2F+c3RQDa4sjuvIYxn0YcenNPabJvs/iR6LKoONeJDWEfAMgYpS1SdhjxRs52A9D+Mfg
 qRag==
X-Forwarded-Encrypted: i=1;
 AL+hErGBcAiahcrA1Bm+Y9Tfid5yZu0O383l0C4v2IBdjV8gLXfO8s0KnsLG84GuFhqbcBA7mSryvUWelMs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEFtEq022nEFEXFgq0qWRMozKknOeG5VY0HnnBZU/9VbJQmesg2
 ONBPWE7j9c4g3narWbnzIcxjLO4moMf+JPaCaQ3o7r8NeeeYRsotRPWf
X-Gm-Gg: AZFdTZe77P+QWRlwMi8IAQTFHvivh62HfXFxwmlFO3ZLSyf6nR/ud0acqNO5Yktu1oE
 ygT/urvnFNN67fA6jaJfvCHbrhv10rsmkiGz/fUPUrANVGo48UAjFhf3GTVa/ezHZ1cwgqvsQ+V
 Wc2xCffNouppF4dgsfcc+LPN8WD6S+JZUR/bsEDiN17c91KfzKreBKtWnvqjnER53F/5fPRkURC
 56kfT87GwlF5f26S9Zx3CrLqc2kfnM2jBRxxzuc8diDG3v8G7G3oOyRPTS58n4oynNa9W5QOqpj
 QHSUJ4qNbq7zSOksCo9e0oR4tFChSnmxbQAPI1e7ay2Vf8K/14puZfUu3H2lWkdONuU/HsrzZzz
 wtuQ4WWx9krfpkUAvYkQWz0LDLYerhBzDARM9TuaF/taJrKWhtaWT6VGyBerdoXfjNtc6E6ta82
 anfppPeZe6MWDpLw0bSMY3HiPO2rSE2s31dAuuu752jCg2isnhYqviQoiUUCcemur26y9l2sf8E
 2D/BuWFEphJ9TL1dCK6LGnzdzMTWU9mehnngdS8r74Q1tik8/pwHgYiYlqPA7TR+FcDaxim0FsP
 uDqm8ZfGc+TWvC46RNBhONLbnFr615dkO50HCV6psjxJzQ==
X-Received: by 2002:a05:6000:230e:b0:4c8:1a8:1fb4 with SMTP id
 ffacd0b85a97d-4d42db336eemr10296817f8f.4.1796549345569; 
 Sun, 06 Dec 2026 01:29:05 -0800 (PST)
Received: from Termis-ROG-FLOW-Z13 ([5.156.12.245])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174fe6fc7sm17925421f8f.57.2026.12.06.01.29.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 01:29:05 -0800 (PST)
From: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
 Mario Limonciello <superm1@kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>,
 Benjamin Chan <benjamin.chan@amd.com>, King Li <King.Li@amd.com>,
 Caspar Adriani <caspar.adriani@proton.me>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Arec Kao <arec.kao@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 platform-driver-x86@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 2/3] platform/x86: amd_isp4: add the OV13B10
 (OMNI13B1) board configuration
Date: Sun,  6 Dec 2026 12:28:57 +0300
Message-ID: <20261206092859.29516-1-saif.elden.hatim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aw84eTXIVXvRtVKy@kekkonen.localdomain>
References: <20261103155313.114347-1-saif.elden.hatim@gmail.com>
 <20261103155313.114347-3-saif.elden.hatim@gmail.com>
 <aw84eTXIVXvRtVKy@kekkonen.localdomain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

Hi Sakari,

On Tue, Dec 01, 2026 at 11:13:29PM +0200, Sakari Ailus wrote:
> Just a question about the cameras with AMD ISP4 -- the isp4 driver in
> upstream doesn't use sensor drivers, which would be consumers of this
> information, at all. Is there an intention to change this?

That is AMD's decision and I don't know their plans, so I'll leave the
answer to Bin and Pratap. What I can say from the code and from this
machine:

- Upstream, nothing reads the endpoint properties: the capture driver
  does not parse the graph, and the ISP firmware sets up the sensor.
  amd_isp4 registers the nodes and creates the sensor's I2C client,
  and amdgpu looks up the "isp4" node for the capture device, so the
  nodes themselves are what patch 3 depends on.
- The clock, lane and link-frequency values only matter if a host
  sensor driver binds. That is how my out-of-tree setup starts the
  OV13B10, since the linux-firmware ISP image does not support it.
- Pratap wrote in the GZ302 thread [1] that the sensor-agnostic driver
  will still describe sensors in the amdgpu and amd_isp4 tables. If
  that driver stays firmware-only, patch 1 can be dropped, and whether
  the endpoint values in patch 2 are still wanted is up to you and AMD.
  I am happy to respin either way.

Bin, Pratap: could you say which model the sensor-agnostic driver will
use for sensors like this one?

[1] https://lore.kernel.org/all/lWYl1YJwDSh-q2Ew2f8b0BweQ4V-SUnPMSMurU5gT1LkqVdrmWFunj0sSgjC7m66bORBAD_jRCFTt1_ZOkotOMukY46rI4ayYbIfPQq4E9U=@proton.me/

Regards,
Seifelden
