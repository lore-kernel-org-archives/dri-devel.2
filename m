Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A8C606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 12:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XmmeRX3o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3665110E1F4;
	Sun,  6 Dec 2026 12:27:10 +0000 (UTC)
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com
 [74.125.224.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 761EC10E1F4
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 12:27:04 +0000 (UTC)
Received: by mail-yx1-f53.google.com with SMTP id
 956f58d0204a3-67da62357acso2624887d50.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 04:27:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796560023; cv=none;
 d=google.com; s=arc-20260327;
 b=q6XxQhcEIedizQNwMo1QRvm2jT3WwZc0Thw+D7DM939XbIDItrF8xZ5iGio+cEqxyu
 93kYo/drh1eSRIIsl0UhYwA/jMlddVgJ7InF4uU4dUknZyjRnJ/suDuBYmXJmA0b9SwS
 ySyIqQi+qyIEpI3qJGw/gHiCkOhzZ0zpK3iWir9rKascqk0Ncuxe9j9uZNeUvy4gtAwP
 R1/d1sgb/Ysk7LhUtwv6jo9pY7no3Sef6TsxyIunzuqmc5XkUNf+PcM1KSlScB6dkKQK
 0ZwhLOtj/P0fPiczmJYhkLHuyWUnf3JD/OaXTEJX1W/nAK0bhHNat5aaHp83R7fitF0H
 c6iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=+2AjqULnObThPEwEAMMLi4aZEeLebywUqDc/gjvkbgU=;
 fh=auFXM3kZRLxChxDx3GHR44G+qXKtC0rEBs2V4MfkWW0=;
 b=RrTabA3i+O1WFxURSNw0YWZVOGFB4f2UvzARUgQZfmGS7uoQz7LgvvAsBeVa3Aj9hg
 2pgqlqWTQqUkk0IApPeAjwdbLx6vvSnEyWAeGb/Lmvwg2CJE7uu2x+3SwvpoUzKsrsqB
 U3UpdZHLPqxF+skUEOsPiC1K0NJ34VZDxuE1eaOTPCpjeMt0x7yZgsFP5VvV57VZX+1Q
 COamPdubc2KHLYR7LNYJ4fhvY5q/n4UASRY6OaUqYMxRKkAXOhVUAVHA6Koz9LzSpIU2
 ludwx0xkkwsVMMZAcM03P8F7zwXjDSDVe4zGnPpho7vy1pC61BmMm393C15ptMPG3MKp
 wGxw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796560023; x=1797164823; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+2AjqULnObThPEwEAMMLi4aZEeLebywUqDc/gjvkbgU=;
 b=XmmeRX3oYbFYaYKwYQehcNq0qrSznTCZ1cnFHRL+CMO1IzAMt3fRF7jRapUkF7HEzp
 khbkQFtO3KzifYg4kGOLYch5e8Q12wQoDHS7/g/C47XayFRr1wxEsB7MA2Cg7XMcyK/O
 goKAL+ySc5xsYyD0NTFKIE9u5HkfkpqDGdlZcOuh3nxn1nPt3JqgUdahWaS85n68Xy5h
 tpPUl6smyBVtDNdmgBpySubxeUocwjtvOcsyBauPoziYvkquPqCFQ5A+qIggRuMCI5iW
 om/ABgDTGkjy64Ur1GPbN89+Vz2Oray1qmaw8LywJsY7wxXaP8MV0sjhKk/9+eEsDDkj
 eT7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796560023; x=1797164823;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+2AjqULnObThPEwEAMMLi4aZEeLebywUqDc/gjvkbgU=;
 b=CnlkAldUrM460TA6XB091nM5uocHv9KtAmNNnjC5CgLkHw7eu8FcEv5I+RCCZFDEBv
 N7YlgKOtNIgrAsNKsLSaEhcIL3bxHEfV5wlF/aqUt8k4epfrUdQ7AlVwl6dK/dz3silH
 GCSwQuM/BLEwf1JmNOi6wJH3PQueusNHxG+2ioNxYf1aHq7ixdkJGQUgjPfzi4ehr8s5
 OgyZTUclSTNCryHsApUK164DX/gHk9ZLsIu8knh4hdRPrWkKAnj+Lfd/1OYgxsTjMm+U
 4LKecdHtnvgzZeip39ndNto5LftGKQZn5j0FK1iCIBrGr5JmBaY2SxNebkqGTqzHbuw1
 D0fA==
X-Forwarded-Encrypted: i=1;
 AL+hErG90sZRSrdHpyCP3ShfO8sGjZJ7ZcX291HNm1lJrQBKzX0ng3+1G8BCUgpLHxctsxtzNfYS2ahrm5w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEnFi78QlE62Zm3ISwaLIE/OmPIPaF9HWOC7g0o3epbPZhLBV4O
 gYe5oE6Df6Uq70to+3N6ELrSMmqCcVM+UYtaDUMLU75S/kkQz88wlR3moD/d+bWOipUylY9o41C
 QxIT9BIU4cFS2vmPmCmH+l3g42AIapvc=
X-Gm-Gg: AZFdTZcS47IVROevmTTu5gD9OY6wjixrBXCtkbF8D/EJEcpI12ofV/KHKM9m953kZmZ
 FpTH6zMVgEYh01EREK4hxH3+xeH48/Sf+iwSC2kIZOH6EsN34DP7e6wRM12Oo8/6kjyq5blKGh3
 O07xm2UrS4xAZeE0sAPX6ZulFdd0sCAZlhwJRVp7S2y04BlsG3pUj6adYtUm5QGmrOAIirUwviY
 ImXhQkzAx7i7aWNyHMJLkED5xDG2J8NAqE8kCENVYvbi/ga+RPac+k0kmwFnpVM8yW3wG+8eGDX
 NT1NWOkStnqbEfWmwZZdOezTkVRF5FCRSAsxzZui0sE0ZbGnCxwA/vj9j4EXynZJFtfOEp0FeD9
 7B8HT3tnMsoaJFhiD2paJetRR7oX3uRUKfP48ir4=
X-Received: by 2002:a05:690e:1504:b0:67d:b9c2:3d1b with SMTP id
 956f58d0204a3-67f7247c8cfmr3150244d50.59.1796560023268; Sun, 06 Dec 2026
 04:27:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206025407.560876-1-sidong.yang@furiosa.ai>
In-Reply-To: <20261206025407.560876-1-sidong.yang@furiosa.ai>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 6 Dec 2026 21:26:52 +0900
X-Gm-Features: Aa3M54qA9U0s4zhlAZKpW1IUziPFy16uJfaAJMf4OO0bSSM5COnBPGWjTA0M8js
Message-ID: <CAKbEznsZaFFvpy9sWg4X6a_GxDyc2w+Rh5XmVaksFeDcV4y-nA@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Count a core only after it is initialized
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sidong,

On Sun, Dec 6, 2026 at 11:54=E2=80=AFAM Sidong Yang <sidong.yang@furiosa.ai=
> wrote:
>
> rocket_probe() increments rdev->num_cores before rocket_core_init() has
> called drm_sched_init() for that core, and the DRM device is registered
> when the first core probes. An open() during the probe of a later core
> therefore passes an uninitialized scheduler to drm_sched_entity_init().
> That is accepted today, but [1] is going to reject it with -EINVAL.
>
> rocket_job_open() also reads num_cores separately for allocating the
> scheduler list, for filling it and for passing it on, while a probe can
> change it in between.
>
> Count the core once rocket_core_init() has succeeded and read num_cores
> once in rocket_job_open(). A file that is opened while cores are still
> probing only gets the cores that are ready at that time.

IIUC, the root cause is that the DRM device is registered when the
first core probes,
so it is already exposed to userspace while the remaining cores are
still probing.

Could we instead defer the registration until all cores are ready?
That would remove the window for the race altogether,
without needing release/acquire or extra conditions to manage it.

The component framework can be used for this.
Roughly:

current:
        probe(core0) -> drm_dev_register() -> probe(core1) -> probe(core2)

new:
        probe(core0) -> probe(core1) -> probe(core2)
            -> aggregate bind -> drm_dev_register()

--=20
Thanks,
Gyeyoung
