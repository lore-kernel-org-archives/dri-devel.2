Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702DC606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=QWgRkqAQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C0AC11255E;
	Wed, 16 Dec 2026 08:34:44 +0000 (UTC)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com
 [209.85.208.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9495710EDE3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:27:45 +0000 (UTC)
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6c2a323e1f1so1540763a12.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797373664; cv=none;
 d=google.com; s=arc-20260327;
 b=WGZu3ymeFIKc8NsHCgoggMn92S7tIJdauEE1bHj8yz4Q6//r008NTha8GXQDHdLiYs
 cY76NdTb0JgUswuvsPqnVN2XwJ0JUYcu6T2izNIzDzQNgbq5Qfse8IU0vt4k3MJK27l4
 YwfQNAJercz1vu5dEmjdNsxx/49eEY2Fa3vN8UdvjTb+I+aqC9Ci4DFNisnO7GylbMxy
 iWHm+0o0jt8lSCcGyVviNiFAwppRTR3xTadXgf/tXqDzbbIVTXx6FdoulfhTSgPGGiKs
 QXFXb3+0rkwdrj7LFcIyi76M7/S8gp0m4CwbcdzFoed7X1qn0s7cFosg7UGMUDAV4fyU
 7c0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=jVd1m+hFoZv4cqOa+Jgw9NtoNFrJ9srEiPn8JJd+XAE=;
 fh=sPnsrTBfyf8JTIWMPRai5UoFVfPNOvm8maZtlClQOCA=;
 b=QuAYIl1WRee9ir//rorbTHG/xJVm8laRamGJd+jMaEbrTWr6L6wX5d70Jgz4f8a1O2
 D+T1y+Od28PsyBQQPt55wm1aA0rDUgZ77HPksv0l/21uQvC2ejDobNm9b3TQtiMiEWmV
 d21GfzZI/WSf8AnmFzowpQmzz5ycuMRusNcZz0yOoUB/JtOIITggitc5HO34FfrMAAaO
 OW6ZP3k6QfLow+SCowzVvUuYF0z2YCYRFosi4JBIIe0LIG4rFnlbee2TDHx+fJrhIBXY
 AYZJVmfzCg8E0fa6XWGJgq8IjsvcIcnwTHDSox/gBAXP7UvnTlfTInDq3V/12fmW+6QZ
 SMdA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nadox.se; s=google; t=1797373664; x=1797978464; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jVd1m+hFoZv4cqOa+Jgw9NtoNFrJ9srEiPn8JJd+XAE=;
 b=QWgRkqAQrfslShLMqXGXzzFDHTqxZLu0LBa95rvKZ9tT470q7vICS0m1/9U4nBAs+9
 rjIIUdhEIeEKSCs35dGiMtOsmih9lPGKG8HeQHV9HHRVvf37LhcYbxRoekOGl/y9CSk/
 WSwziGIB06tmC2IOKRS1g2/69mSafFBtf+3rLN6nqHQTzejdfVZm1jzKh9n0ZLaJyzlT
 JgJUKf46T3CGWXeNVa5HXRiFZFr2qdhSC5SfTiBAlBxW7og4IvnF7yggUQPaiY/B/BpQ
 NAzUEwUmmlF67vHil2Tu7vpx1o/XT7FeX/N9K00143BuNr+RyXITGcQ8XDE4mjAh8bL8
 9fzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797373664; x=1797978464;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jVd1m+hFoZv4cqOa+Jgw9NtoNFrJ9srEiPn8JJd+XAE=;
 b=vgz4LOZe2Rl840oSIZZ9mSa3ZN6+HgMFN5LFmggyOnZ7d9bOFjsOTXWr8bw3xxeH7v
 pXKBRQp9dzdv54Ag2Ez8IoamsQQ0oMtlOZnBdokB/xYlpTOLSLPZB+HViOBQHtSfdy4H
 TOo6CW093F3WR752fxe2jXADuqgz+evCcxUsgg7Ihx0noUVGW/UGj3M+TVdf1xdUhvQ3
 9HX3re3dWtSwZIK0c5Gd8WYGaBBgxkuko4oXloEmc05hB/gPX/LapkibVFwquqaMSnq+
 zhCNyLiKaytfHgw1rRuH5Az48eDYNgIV5+xILqmcA6+dRnM5WTD0r/qAI4Otc2yrwxnm
 PYVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG38SLS+dbkpDKm8eXDaJ8kHIAq7sbzuntVH4kat8WKzxpybO5fBjgGq9JbqF3I+i2EMDRetQj8nrU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFsdfbZCEy4VaOOKm47Jf2s4CZRExHzbdo3kgXPoqpCEJcOnD+U
 /B9OumlfvbBLM9Rb6ip+stq9NzrPoV0zLsr0n3avLwYQEt9xLKQS2jc9yDrXZmP27vnmASV22xh
 WNE+pbeeUgQ4sXHXJGi8BymrZqqzw9uH5Ip73nWTe
X-Gm-Gg: AZFdTZen86ixGEaRVAoDPGfpXK8cK55pfyYWgt/sebuE2ELtBR+t9/m32+/6dFWiOyd
 BwQ4q9zPjXCMb/Cuy5Wd89vYOU82cnPoKnRly+uPVr1Y9xDC9fqnSD7lwBw65G4xmSXxdChVJeY
 FpjYCkBPuFPO+WJ+U4RV/vpBLYN4cuVzNbjtKVYp7wdfI8QWf6lZUGyOAPiXdCF4hQv8ilXCZCq
 TgyTXAYqlSWC7JwFo6rU4Zr5+trEdSpn+dqRRAljYFEt1qGry5wcq5uKokNE51hsQZXtQgwe3gc
 wdLt63Yv9MSjkmPD1St3C8xSvZxkp0K6k0foKZacSsBEOh0BRXhenkZPzme8BUvxn8famoHmwGE
 lzfDve3Ve+YAmMCQdTcGfTEpJyIKTp2r3E3OFRVnubml/RN1M4Kvwjp6e7RXLik/AZmVqN9o3k4
 jmPp7aalVXsEvSSBU7oF6FZ9mfS7UTRJsWViKLmsD9g26JAk0imea+XkI=
X-Received: by 2002:a05:6402:2102:b0:6b9:c43e:19e9 with SMTP id
 4fb4d7f45d1cf-6c960b58a07mr229530a12.16.1797373663747; Tue, 15 Dec 2026
 14:27:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat>
In-Reply-To: <ayFwANyYfKsZjL6X@houat>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Tue, 15 Dec 2026 23:27:30 +0100
X-Gm-Features: Aa3M54rLNTWaAn8gUONthotUx2pWUXzeadZWK1rTTebx4436EwwpWLzlYBaw9jw
Message-ID: <CAMN5SjaCtwsiqs3B0xjxEmvuVsHbhnUDPdKOnrvEbAMZXW3x_w@mail.gmail.com>
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
To: mripard@kernel.org
Cc: maarten.lankhorst@linux.intel.com, tzimmermann@suse.de, airlied@gmail.com, 
 simona@ffwll.ch, dri-devel@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

On Tue, Dec 15, 2026, Maxime Ripard wrote:
> > If "max bpc" changes, connectors_changed gets set, and that always
> > causes a full modeset. i915 and amdgpu compare the old and the new stat=
e
> > and skip modesets that aren't needed, but they only clear mode_changed,
> > so it doesn't help in this case.
>
> Then it might be what we need to fix.

Hi Maxime,

Thanks for looking at it. I checked that, and I don't think i915 can
clear connectors_changed. It sets it on purpose when it wants a full
modeset that the fastset check must not skip, for example in
intel_modeset_commit_pipes_for_atomic_state() (used for link
retraining), in reset_link_commit() in intel_tc.c, and in
intel_dp_initial_fastset_check() for an unsupported link rate. If
the fastset check cleared connectors_changed, those would turn into
fastsets.

> That's not the same thing though. max_bpc is the upper limit userspace
> sets. output_bpc is the actual value used.

You're right, my comparison was wrong there.

> As far as I'm concerned, the connector did change but the mode didn't
> necessarily. So it's not really where it should be fixed imo, if it even
> needs to be fixed.

The kerneldoc of struct drm_crtc_state says that mode_changed,
connectors_changed and active_changed "are intended to indicate whether
a full modeset is needed, rather than strictly describing what has
changed in a commit". That's why I picked mode_changed: a driver that
doesn't compare the states still does the full modeset, and a driver
that does can skip it when the result is the same.

On this laptop the panel goes black for about a second at every login,
because KWin sets "max bpc" when it starts. I first sent a workaround
to KWin, and Xaver Hugl closed it with "The unnecessary modeset should
be fixed in the driver rather than worked around in compositors."

If the helper isn't the right place, would you rather have the helper
leave max_bpc to the drivers, like i915 already does for "Broadcast RGB"
and the other properties in intel_digital_connector_atomic_check()?
Then each driver that reads max_bpc would need to add it to its own
check.

Thanks,
Andr=C3=A9
