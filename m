Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA06606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZ3LbygO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F51A10FC3C;
	Tue,  8 Dec 2026 15:44:25 +0000 (UTC)
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com
 [209.85.219.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D68310EE6B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 04:12:55 +0000 (UTC)
Received: by mail-qv1-f51.google.com with SMTP id
 6a1803df08f44-92123971d1bso27776506d6.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 20:12:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796616774; cv=none;
 d=google.com; s=arc-20260327;
 b=QCRkJgJBXdAUDyauVl38Hdrwm+RP3neUUYATXcrErGjvLD/hRoPq+XsKBZvX8PYRTA
 DJ0jQdQ6M6X3jvhWvV62/zdd6GUDfsd3QvLd1BMVi/TPeZwaIs3fNyHD9CoNRyKJEHP5
 06IeV687EdUM3fKT0UaQY2n/56VQEzIsiVdITQNWUYSaOjYv1P6mNwX0h8T+HKkjQK4d
 stPb/7GBz5QdE83HylEX4QJZsjj/J/Zp5PL6CWlZ0EtgxtPGoMnkYRWCvJIwrOAV3/Lf
 pXm8h/YY+NVnsB/Mq8J05F9yb9Gb75fYJ6tiYNSZg9TD9MvuP0j+C0CPlXAIpC5u8oJR
 0JAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=v8edlIVHjxgPoV/oEMGgicnmjaV55AD2f0wEja/kET0=;
 fh=eAhDWwzJzJEx267LBD7gDyOelbmWCr9XPFKbGSt9VvU=;
 b=qPZfxbEGZrl7qM0ulUUaDb/4QxXFEwZJ3VFsX7EiFkI/yxOJ7z6LrZZ2dWo3LKVIPm
 yoyOBRA76M7+oKMZ3EpkswKU4ezzrxZsUDRQgn9ffuTtApXipAsh7UpLvveu4PC5wBjX
 mScIjjJzyFW+2WTHQlt0/6LfIw3cbkpeydCsBKjLcURkPIedpIiDD2HMO1R3egrDpd9B
 9K5+lpJxsikIyeZgFRy0skrR/kNGGV9VM8aMQWBZObQBsuZeR3jKkwUqMwFc9xtieFpl
 IdrwAFTXDIUfZNrwobwh+EFGZLa1P8ESGlvcJPgAFuyeNDUTApj5KG+QPC4wKrO7syXO
 kDWw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796616774; x=1797221574; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=v8edlIVHjxgPoV/oEMGgicnmjaV55AD2f0wEja/kET0=;
 b=RZ3LbygOPP/a5RJTV+OCiNs32l6Pgv27ISdZ3z7QfksF0/8iyAnGrNXAt/8PVa0jn9
 fVrimNoK9yiTdXEu99QxiUXXx7UthTgbTlIiMk8B37CHK1TzdzLSPP7D9FWcMtWupYtH
 +tIFE0qjMkB9Hq6nGEWTZz8IxvGG/B7rFC5LarS+4Xd00xZEu/uHZNtW6BZh9hnqOLFe
 baygQFKCkbKYlJ6p4XSESPoSWgBOmc8NSXRl5Ayh7QBCx8xLfDZL1uvJkE2A+oQA9K3z
 KWkIlkh/PY9tg/PPHmesAmbHUOLaEOKiOs4pVG21stE/XHPAAkcv5gwcRZwPvXiqJth0
 Mp5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796616774; x=1797221574;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=v8edlIVHjxgPoV/oEMGgicnmjaV55AD2f0wEja/kET0=;
 b=2Qz4FuX0adxNeQH9h6r6CGSfw6Z0Ud5G4hJziUTzU77jeksx2dBjSWS/RNkF2UrFiG
 yXprL8+84N+W/fH0H9+j+4q03CL/YnW/E6PJXBdHvw7MI0Mj/L16T3lmS+BY18KXQyjR
 PhxdsMDar3hvRbQ4Yg2MX7u59fxve0O9SBJbHqiSrmXysf9zHI3sstv5ny4dSS+uD0AJ
 SSLKmUYrmo0ALzDECMQjkYWkk0qKBBU+KN3HLN/VxUm+h+AokpO2O8QXh0o3yTfpIu6y
 F7Vs5m58HqM0fsVVWqHkW+AxgJNx3u1+pqUSu35QjOuAQFMhl91dH9CnVw4tfPOcusN/
 ahNA==
X-Forwarded-Encrypted: i=1;
 AL+hErFee6JMgquVaVzzBqtYJgYaMeyPVS7KpP8iVLSd/e8FLjN70SmgcKuhxkHYaJTfzofTsy7vok7kPXQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHtOFuShRqcj059z/Yv0fF2xYIqQUMh75fF8AtjNv9eDYwZitC
 xbVKIj1IAHnaDxYzab5ukdDd97PLX9yUemWJu6Smf7D5KFOBsOkLQlKI7WLTZvtjrvXuc6d3JSf
 qZywROXbS4MMPlbf11o+ws2Cb2GTcGvk=
X-Gm-Gg: AZFdTZfZCPUCtmYMfc7uR9FMkl4ovVExWKhD4KpomIsipfv7Ygq9wDXagP/YYxHx8MR
 +DwYYH9yDQyET7QcCqQKfSzWlEKXH+goQ/49SmZHGBG662aQdCkY4+YB6XAh7/OCbKoHklwmxkH
 3H9t/IiERivNhlZ8PATQMC3jGm21ERb/qEwee/icXdY01T6P5gqNbe07DeQyE8B96gkr6ZzdjF9
 Rtjyum4TWFRni5oxLE4uPqO7fJOvryHRm0TqMeyAJv0uNrp9dt6GSaMdsuwKnWxlt45qXZO5dM4
 Z41UWwTdmejQMGizFdy3v1ltuipBqQRuW3Sl3K9GNoEcIsG1VqOe9ni6/pbDL6x+X9lO/ccoFFs
 N/WOQoLpSsgMLpJ0iI8tE45dLLC2sN+GZhTkPegLdkA+bxK6oLYj51bsyf+MvmA1J+/5gu0lm9g
 iMZR5phPxW7OBC9HHihKIB/VNk
X-Received: by 2002:ad4:4eea:0:b0:91e:ef31:77c3 with SMTP id
 6a1803df08f44-921e2465327mr145241106d6.31.1796616774257; Sun, 06 Dec 2026
 20:12:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260813112634.11455-1-weber.aulendorf@gmail.com>
 <20260813112634.11455-3-weber.aulendorf@gmail.com>
 <481e5381-d9de-4bab-9995-a43637782b06@amd.com>
In-Reply-To: <481e5381-d9de-4bab-9995-a43637782b06@amd.com>
From: David Weber <weber.aulendorf@gmail.com>
Date: Mon, 7 Dec 2026 05:12:41 +0100
X-Gm-Features: Aa3M54pMv1U0BVWF8Qium9vDIFucbm6EXjolWJAPmUHZvHoeJjnCfpUr6d1R5eI
Message-ID: <CAGhvhaN30xKvLyViXP-iaNVSGvoJ5myXkRdbmgQOkw-9JG2a8w@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/amd/display: Avoid modeset for ABM changes
To: "Chen, Chen-Yu" <Chen-Yu.Chen@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com, 
 alexander.deucher@amd.com, christian.koenig@amd.com, 
 Hugo Sales <hugo@hsal.es>, Alex Hung <alex.hung@amd.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chenyu,

sorry for the late reply. Sounds good to me. I don't see a  problem in
dropping stable. Tell me if there is anything I can help with.

Cheers,
David

Am Mo., 16. Nov. 2026 um 11:07 Uhr schrieb Chen, Chen-Yu <Chen-Yu.Chen@amd.com>:
>
> Hi David,
>
> Sorry this sat for so long. Hugo's series [1] carries the same change
> as its 2/5, together with a patch that commits panel_power_savings
> writes from the kernel, and it's going through our promotion testing
> this week, so it might be easiest to land it there. I've asked Hugo to
> credit you.
>
> Without the forced modeset, an ABM change goes through the fast update
> while the panel may still be in PSR, and on DCN 2.1 that hangs DMUB.
> Hugo's other series [2] takes the panel out of self-refresh first, so
> this change has to land after it. For the same reason I'd keep it out
> of stable: the PSR events that series uses only exist since
> 3c108046e1d6.
>
> [1] https://lore.kernel.org/r/20261113-abm-sysfs-commit-v2-0-5808d17a7e89@hsal.es
> [2] https://lore.kernel.org/r/20261113-amdgpu-psr-abm-update-next-v2-0-27ce790856ea@hsal.es
>
> Regards,
> Chenyu
