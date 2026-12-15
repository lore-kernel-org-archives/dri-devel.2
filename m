Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D56D606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWnF4W3B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E146410FB45;
	Tue, 15 Dec 2026 07:30:35 +0000 (UTC)
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com
 [209.85.215.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 984DF10FB8B
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:30:29 +0000 (UTC)
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-ce23d98e37cso207880a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797319829; x=1797924629; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1cvCuovqJEDs3E7rIOrfMZDT3Vh0xsShF/AQC/W18X4=;
 b=vWnF4W3BNIJ9xrT6m3Fw7ejM9uHhvHfEjHSi2CRfQWfNGHEr+EoF7TTbYo3tK/LwfJ
 m+XejtpTpCbFZe7mZ13SA7fhez/cA/jgP9HFvi5VhVFEYIFL85u1zYjUpOvGJL6KlWDg
 odX2Z3OBr+jPrIlXdt86IFrgkTtG2EHoAjqXFDAW5eLxL5LUBfeYjsjSTkgrw1T/4f7N
 CuDwnQLz57obh/D06ocAcLu2EL/MtNi9I/jj5WiHM+1cUpKBLJX58uDX+jiPrXKLpZoV
 u7YnwDqKoAJ9g5hWmsPXocAkYT066JXONzvU16dvkatLlDk3CU4zuCX6q/+EEXeNQevM
 Sgvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797319829; x=1797924629;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1cvCuovqJEDs3E7rIOrfMZDT3Vh0xsShF/AQC/W18X4=;
 b=ptEbq5ez76G6YGk4dpWXNjyVmYy5Y9AQRTPc73Ic3iR11Jjrr43mgeIFEPHQiLshzt
 RT2I6LttA3alc8CGDY7Ona6d9/Fca4cS7ktxHsuXNnIgZg4ODkbAwO63B/tUrx/EjYXk
 cq9LgvgcmmQqTCGvH8y7f0CyH22Ch5sUc8mYWC42y4aC4BU4w8wp9FmOdl009YuvlRyS
 4gKMrC/CllnI8I5DPh6zbBF6cOgbYKzyscGQbUlO4BK2U+2Xfm9+YGwt9zzIJBFMkxZu
 +NgWNR7DRsRVGmm9XnPi/Y/z4L6yaTDigAFTiRCrLBHiU2pgqui6zXUJlGbRZ4qV2/CM
 Zjvg==
X-Forwarded-Encrypted: i=1;
 AL+hErGJscLQpWWnWPMs3g7dmngIpx5DOOdCcaOQwssyb7qWCO8/Da4eUDY3CnEiuo4bXKIOBqGTyxWoBFg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+zSW4XC99MzueIU0JteuaLW2Eg00N/qfrg5U8vKTphdjOdpTST
 /2vJ72rlTqvqijlqyPKnqiVkPb+NBZOGXjYfpVKOV6bpg50q6W4oCaLs
X-Gm-Gg: AZFdTZdUWOI4Z2wXVe4ZAGTlxRSOutKusDj1xpyGfyDKrW248qfkDVckV6Dl2EGwthk
 XZZnUwd41etsBY7C6xSG8EmUh4IbtmAb5zP+f+2rAvHJ7zu6I211Y8WijhOt2PLMgqZIfN4RUyT
 Ct+BtoXFWaYxvuF4dDoEdYB21dTRsQvfHumgSfqJZxkfFRcR+jJSX6U9EA6BZtcd8baUNoTXeCa
 4RZ8DFZwbEMZdYaKTYAdZ6c2GOPx/HR+h+ZUBYPQwZ92hxA9BGcrmJSOKa+ba4u6Yh7BaUCgxjE
 PH21rkvJSSXDyfSlFKyMNRPM+T5PWf8fJgead7oiRqn0v0souuZkkNkQwm818ZWe+pkiMxHZEbF
 hOqovWNbxVf1PFT4HvsVEvnQIjN+2eaIV1v7OOcSYGPcv4S5+zMcQbnCdLyNLbGsiTDl+6rt8++
 YcrISUsYYTw7MPPSgopB4aiKOSE/pNQBLAlSOdX299jbpR43ApTDINkgiSw7T/KiwJxl3/NAlEH
 YzOSpa1timwssbclFQKBKECpJbxjR+ldVtssa6Qi//sCLhluFxEHk4eTXi0Kx9wBAQXnckjDl0c
 BkWJmMzb3CpBmL9cuuLXRJZOyhayNq5eLo/fm+dF53RMQzG87a439bbJfpLpGXivzqEzgrHhAzn
 hAAjsAgVoeUuMQ4nzhNTPJiq9KXgQwEQ9+nNDcwLMyPnMaII7u41OvnHDunMfkwpq8FC134GAA2
 Vm3AkpMaQ1WsZe7Qlz3xfIpSyy2jph8+qDiHTvmboedq6JTziuCGDe9dOu2rtvdLbq8A==
X-Received: by 2002:a05:6372:458d:b0:3eb:b9e1:4341 with SMTP id
 adf61e73a8af0-42707bff512mr1427093637.67.1797319828965; 
 Mon, 14 Dec 2026 23:30:28 -0800 (PST)
Received: from lcwang-Precision-3630-Tower..
 (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3c83c89d2sm840244a12.1.2026.12.14.23.30.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 23:30:28 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: "Thakkar, Devarsh" <devarsht@ti.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, "Menon, Nishanth" <nm@ti.com>,
 "Raghavendra, Vignesh" <vigneshr@ti.com>, Tero Kristo <kristo@kernel.org>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 "SAHU, JEEVAN KUMAR" <j-sahu@ti.com>, "Hegde, Yogesh" <y-hegde@ti.com>,
 "Sadik, Shaik Mahammed" <s-sadik@ti.com>,
 "Bajjuri, Praneeth" <praneeth@ti.com>
Subject: Re: [PATCH v3 00/14] Add DRM driver for Solomon SSD16xx e-paper
 display controllers
Date: Tue, 15 Dec 2026 15:30:03 +0800
Message-Id: <20261215073003.3145228-1-zaq14760@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ax-zZGuTCiZkyrHR@houat>
References: <20261019213726.4145532-1-devarsht@ti.com>
 <xlv1o6bweu88.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <avMWcdpHuf8CX41p@houat> <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com>
 <ax-zZGuTCiZkyrHR@houat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

On Mon, Dec 14, 2026 at 01:26:39PM +0100, Maxime Ripard wrote:
> I guess part of that issue is that you don't have a compositor that
> always run, and maybe that's your issue right there. Having one always
> running would solve both of these issues.

Hi Maxime, Devarsh,

I'd like to share some experience that supports this.

I previously wrote a standalone DRM driver for the Mayqueen
PIXPAPER-426M (SSD1677) [1]. As discussed in that thread, the plan is
to fold support for this panel into Devarsh's SSD16xx driver.

Using a downstream version of that driver, I brought the panel up as
the primary display of an RK3588 board running Android 14, with
drm_hwcomposer and without any custom KMS properties. Since the driver
uses GEM SHMEM, drm_hwcomposer imports the ClientTarget through its
regular PRIME path. (The slides also mention a CPU-copy workaround in
drm_hwcomposer; it was only needed with GEM DMA and is no longer
used.)

SurfaceFlinger acts as an always-running compositor, so the DRM master
never changes; apps starting and exiting are handled entirely in
SurfaceFlinger. Screen off/on simply disables and re-enables the CRTC.

The main kernel-side gap was not a property but the vblank and commit
completion events. The panel has no scanout or vblank, and a refresh
takes several seconds, so the demo driver fakes a vblank (downstream
only) and sends the commit event only once the refresh has finished.
drm_hwcomposer waits for the previous present fence before the next
commit, so the pipeline throttles itself to the panel's speed.

The driver currently always does a full refresh with 1-bit monochrome
output.

I presented this at OSS Japan 2026; the slides are at [2].

[1] https://lore.kernel.org/all/20260529-bar-v3-0-5c2ac1c751ee@gmail.com/
[2] https://ossjapan2026.sched.com/event/2YNRL/

Best regards,
Liang-Cheng Wang
