Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D896C606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWVFNdWz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4D2A10F88A;
	Mon, 14 Dec 2026 17:23:53 +0000 (UTC)
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com
 [209.85.221.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72ADE10F71A
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:13:56 +0000 (UTC)
Received: by mail-vk1-f173.google.com with SMTP id
 71dfb90a1353d-5f03ccb1e11so1109840e0c.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797261235; x=1797866035; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:cc
 :to:subject:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rl5t2AZZHRTBjgV4kpVrjFGjzvrkU9CxYecu4KFQU7w=;
 b=gWVFNdWzgnBAILc97RTXuMexbnomqKbKEkiMBC9MwqHFLmuPpmYwPBB1Ogg1YdsX72
 VTSJDEH8vcCXt3g4WQdMQlSxUWySKfN5m63nhHt4IaPNJFKEoWOXuf2QZ3zLISYP8pQx
 FD3MOishDP1AkUu5uzZMTopwoDISxUfu2qpeoBaFPsazQWCCCh5hAZDsTHbsY1n/i3Ak
 bNkzlBZ863p/Odc6EkN2Mt2Ail5oQt/6lnFU9GGwqpWs1EnP9lUQkV7NkpSaeK6np/S8
 6pHyOklBRyfT0/xO4zOB6KkMkddkadw+qFexXiNUH6oWu17IWsxEfSmW5Ynmo+4cL4dJ
 bb4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797261235; x=1797866035;
 h=mime-version:content-transfer-encoding:content-type:message-id:cc
 :to:subject:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rl5t2AZZHRTBjgV4kpVrjFGjzvrkU9CxYecu4KFQU7w=;
 b=iALpLOAweTiCdPKIg1e2nvG4emvVK93nqCJVN10vMWJVgKQydSkz46mObQIpl28fJG
 XoFl90eJR6YQEJqhRb0KxHrcSm5etuf+2iOzFez797atQJGLl6ifFHOLQmywPczUhy/B
 5YpptRqpIb158dTwgAmSIx9CJmMNI560MXLmRc+9lY5pI41tBQipmiLahZekGzGxbgc9
 fjFInjLQ7LiDdI7StGuQJRlGSU/h2IWmfKs+O5/8n1YomVZd51coa2v4PF5OA88QVcKM
 4IGZCm1nYY8V9GPwN9NEuX86IIytZURPpu/iG4gN+1fay/8Vp05R6yw6p7yGg7tLoIwz
 NQRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFrDD9HUFUuS5LHf4JOjNMXryneEHn4ZwET7sphp2fhdfU5eZMiU1EVvmPYMWsZRCtnXgVcpOfSFkc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFVKs8+yfBAd8YMGn884DAQPecphCoS7veeu0VUqkaPh0x0GaeP
 IUg7Q12jiwE/a8IehrJd2sUfVB6iCuHrdbT79njGehS7cRoB6QEPYABf
X-Gm-Gg: AZFdTZfUAnLgKtI0SJeuJPZL3Y19Bf+pd1+6BWuQPMSy6+FC7/71bkIoaBEuslB9P6W
 jgZK0wl09Io7EOxEljNf5QyoA1lxutwF5BRvG25e9NphvLov9U6zbWBbu0mYG8F75y6k0drpmB2
 WwXvGNNflf3bQNot83njFS9fDp/7NCPre3R/MansC5YZxZ9Fg22JIWzBZQ8ZGjhHCtkCDmwyBnp
 f3xvPY42s+cRQumvzKtkjnGj799kWVqdUKQ6F25cqUI8A0Tf2lFdpltNSV4yFd5KcXGw0BOUI7I
 BObaM6CpndWcY3+H/DXSekaHCFBE9GzpsCM6Qa4qsjb2lvUcdLJ7DKMJyQFXYJXL+3fxcyQ/Ch4
 Hg+tjo5aXo2Zq5sh2voKmdA0i33YlDXEwSP8hxZbNyZUQhCPxivazUxy1KIlnZQOhwuOYj70knA
 zd6rNLdUqose2tOQ6xN+q/lbW1J8/V83ieB7GOu7zN1K7tdN6YbB/rOFUa7cKIU+NDKjxq3nMfI
 9JFR4DBWSNemnFf8Waj+UN1a71qo5iXg8ucKTM5uGsPr1nVPDpiaPAxSPGgcxuq+jIVqWZ37CpR
 uFa/ceL+uOzYhawEbF4hI7fPMI6fdaicz7S/
X-Received: by 2002:ac5:c005:0:10b0:5f0:1235:9250 with SMTP id
 71dfb90a1353d-5f180241be7mr2220716e0c.21.1797261235169; 
 Mon, 14 Dec 2026 07:13:55 -0800 (PST)
Received: from [192.168.68.71] ([2607:fb90:7605:cbc2:8297:551:6287:3547])
 by smtp.gmail.com with ESMTPSA id
 a1e0cc1a2514c-9a1479d7b00sm1980949241.9.2026.12.14.07.13.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:13:54 -0800 (PST)
From: jedace07 <jedacev07@gmail.com>
Date: Mon, 14 Dec 2026 11:11:56 -0400
Subject: [RFC PATCH 0/2] drm/nouveau/gr: Try R580 firmware on GV100
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org,
    dri-devel@lists.freedesktop.org
Message-ID: <179726111635.85809.18138761194638772466@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lyude and Danilo,

Would you be open to shipping the GV100 graphics firmware from NVIDIA
580.196.11 alongside the current files? Is there a preferred naming
scheme for a second set, and can NVIDIA publish it in linux-firmware?

The FECS and GPCCS signature records in 580.196.11 specify firmware
version 3. The current records specify version 2. The bootloaders
match, but both instruction and data images and two initialization
tables differ. Keeping separate filenames lets older kernels keep
using the current set.

Patch 1 unwinds a partial load. Without it, a missing GPCCS file
leaves FECS registered and the next attempt fails with -EEXIST.
Patch 2 tries all twelve files with a provisional -580.bin suffix
on GV100. If loading fails, Nouveau retries the unversioned set.
That retry ends before the GPU authenticates the images.

The versioned files are local to this experiment. They aren't in
linux-firmware, and this series contains no firmware.

Both patches built with W=1 on v7.4-rc7 and apply to drm-misc-next
at a9083f011185. A host test with stubbed ACR registration passed
35 cases under ASan and UBSan, including removal of each file in
turn. I don't have a GV100 to test authentication, execution or
suspend and resume.

I asked OpenAI Codex to check the R580 firmware for Volta and
prepare a Nouveau patch. It traced the firmware selection, wrote
the series, tests and cover letter, and ran the build and tests.

Thanks,
jedace07

jedace07 (2):
  drm/nouveau/gr: Unwind partial firmware loads before retrying
  drm/nouveau/gr: Prefer R580 graphics firmware on GV100

 .../gpu/drm/nouveau/include/nvkm/subdev/acr.h |  2 +
 .../gpu/drm/nouveau/nvkm/engine/gr/gk20a.c    | 39 ++++++++++++++++---
 .../gpu/drm/nouveau/nvkm/engine/gr/gm200.c    | 20 +++++++---
 .../gpu/drm/nouveau/nvkm/engine/gr/gv100.c    | 14 +++++++
 .../gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c    |  9 +++++
 5 files changed, 72 insertions(+), 12 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

