Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD79606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=Nsd5EzJQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3C3910EE05;
	Mon, 21 Dec 2026 08:36:27 +0000 (UTC)
Received: from out-2uec-a98.jellyfish.systems (out-2uec-a98.jellyfish.systems
 [63.250.43.98])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9CDC10E818
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 12:24:39 +0000 (UTC)
Received: from DESKTOP-OMEN.lan (unknown [178.226.34.52])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail.spacemail.com (Postfix) with ESMTPSA id 4jsgYk00Klz8sWN;
 Sun, 20 Dec 2026 12:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
 s=spacemail; t=1797769466;
 bh=EL7uWAAcAOTh7XUb7AiN3Y4xGRMYixBborsqjJaNqDo=;
 h=To:Cc:Subject:Date:In-Reply-To:References:From:From;
 b=Nsd5EzJQ/iRGRykJcECSikt9DBdO3Vdr9+lw0xUuFB1z7KbXgD4m/60Ui4wBg6hPk
 w4/Rn3pHDkh0C5cAFD617lwC0DpLKiNP44WSxK31aj7l0q6s1K/nYzJsB1WryJAzQk
 hBE35ylITUYSt67g36B2SwrvZ7WBZvgX7GLml3u/vXgOzoJzYkt/rE0OfxE9QgtDVK
 oU+3qx8zpawDbJrHMgqKJExlZlCy9KMrU3j102eohekDMhC/ThuLXQBpI82ZMi9lzs
 JmQhmS5ZP81m0DOkCM8gNDX6FHW8OSHhyXRioSMYSmaZtYygJ+hebeq0wvJ2lrTXOM
 uykP3AmgfMbpQ==
To: deller@gmx.de
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-omap@vger.kernel.org
Subject: Re: [PATCH 1/4] fbdev: omapfb: Copy compatible strings with measured
 lengths
Date: Sun, 20 Dec 2026 13:24:24 +0100
Message-ID: <20261220132424.11018-1-github@ilyasm.dev>
In-Reply-To: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
References: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Ilyas Mallah <github@ilyasm.dev>
X-Envelope-From: github@ilyasm.dev
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 11:41, Helge Deller wrote:
> has this been runtime tested?

It has now, on a booted kernel, though not on OMAP hardware.

QEMU 10.2 has no OMAP2+ machine, so I booted an ARM kernel with
the OMAP DSS boot init built in. The config is multi_v7_defconfig
with ARCH_OMAP3, DRM_OMAP off and FB_OMAP2=m, so only
omapdss-boot-init.c is built in and no DSS driver probes. It ran
under qemu-system-arm -M virt -cpu cortex-a15 (gcc 15.2). The
device tree is the virt one plus a "ti,omap3-dss" node whose
endpoints lead to an encoder and panels with these compatibles:
"panel-dpi", three strings, five strings including an empty one,
an empty string, an already prefixed "omapdss,..." first string,
and a disabled panel. A static init reads every compatible
property from /sys/firmware/devicetree/base and powers off.

I booted the same config and device tree twice, on 7c63fbf3688a
(your for-next base) and on fb23576894 (patch 1/4 on top). With
initcall_debug, omapdss_boot_init() runs and returns 0 in both.
The dumped compatible properties are byte for byte identical:
the encoder and the panels get "omapdss," in front of every
string, the already prefixed one and the disabled panel stay as
they were, and the DSS node and its own children are untouched.
dmesg differs only in timestamps and the function size.

So the patch keeps the old behaviour for every property shape the
init code walks here. The hardware paths are untouched by it. The
script, device tree and logs are available if you want them.

Ilyas
