Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C506606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 01:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szYBy2Mh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D06110E426;
	Wed, 30 Dec 2026 01:29:30 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DF6310E2BC
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 01:29:24 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so46498155e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:29:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798594163; cv=none;
 d=google.com; s=arc-20260327;
 b=hn8emedVG9cLcYs6y6oerZjFx84r6rtxZr0Fl3KJZZupfp7Omabu2bqEyJc7IJCm7V
 5s+l+U6GnHLdUZkPs+FSyhkJ2Amfm3sivUi6JDm8TReLrRCXIvpiHmvmlompDqT7SNSn
 bRKDhCjnzOZzNut+cOK5pzF3s2S0ulywveLaksZSEaC8mFF63BebaFom47ZZHSHCVrJR
 gcEaFPVw4a4fzLhJoNRWetcsa5Q/uLgr8wcNDbK7wfLOCnBUXWgA/nYchc4QzuBQFIYZ
 JFfMrjxHorxc8Nzd4jwH6UaLgSvefcQo9h68lVgeh5XvVOzhV//NAOxZ2ImQisSx7Yg3
 ws6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=fiCcKemzPQ4ZF5EdjF4Y3cW0tX6NiEHXr+/Gvn9dLiE=;
 fh=INDxi2+OxHVESHJTrmn6Gtq/Z6+3r32/BQHNN/Ee7A0=;
 b=b2Z5nYwpFXerFZ9Gq+/l+3aCssMUVvP95S30KWEFRkPXnnNZYNTr1j2n90YOc9XcbH
 kymQr8XmLTWWa+DpCQlYQomfEt1e9hfZnBlZz1BgiKTkKYxNY7B+z23b4FEphx7MTo/h
 Ap9bfAFhVYtImN9Kjqd9H3151SlLkwbvOujGjCDi+4BrxXl60NUp+CUIxVBZKTj7Zee2
 SsMNsEcJ4LV1Qeyg4Jmwk9ovIQXk/BcU91qOpFlvKxW46fSynhgN9XceuH9lHvBkpuEo
 j6Ah3WRt7HayBdXnuqGYtyamr2uGHu4gEIMfm9iTSBhc0py3cOB8ajKeRiVbB6vNrmQ8
 DfwA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798594163; x=1799198963; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fiCcKemzPQ4ZF5EdjF4Y3cW0tX6NiEHXr+/Gvn9dLiE=;
 b=szYBy2MhrfAYURlSG83W3EHVpV1EyJclFrgzbsK57s9SwFHCw+TtZXf66M81Kir/xc
 2VTXS2vzksDo8q9g3LSUAwRYoN/dT7WcXxtkKuMGjVLkOfIeJIl89lkuS9BJnUCdhNMF
 2Ccg90kkgVwyZ/x0MaRPBocgSXRPEZ/6GOHNVVXaODkg7MNKmm2dBeRvTw/3utPEthdo
 +tY7f1WyvmgapFJ/IuT+PAOYeNk0GIIajlE340UiiCDgdiHvpri7Rcn9H5PHLxZajyMo
 Lx3MbVv9C+jzssu1/XqSTgp+EHS6w0uGGQi6zyU1VUwN1nsW9O/RcGtF05LLnL7D/m5A
 b5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798594163; x=1799198963;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fiCcKemzPQ4ZF5EdjF4Y3cW0tX6NiEHXr+/Gvn9dLiE=;
 b=CwuPC2rpIXMpx8Qxcl49gCxYFXUyIA2s5qxQAmASDlBoDV8TnuANAi+cJsfrlMkIv6
 XT0a+D8EqzAUD8GSOlDjRPmfiDuv/2+MSQ+uzbMIe+BmCV9z7NJpxzi4G7Qve9tSKSdR
 RGPujKtIlYcmNQDmojsIOhZDuxJqDpDZVZwY5lbE01zpAEsYNfR6D6M3/u5ua2S+H9OK
 Rkzgb45uuoVOkVALduyuijQ0PQUOYN6hvkhFLlWSDUP9U6VkQsFajKwhO1tvDNCKtx6w
 G0+TBpm16bzaIzkFN/EIc7qkz7+Q0eZhZyQZjWFLwoCbV+8n2noK3h2hiwfwosriwSfy
 n1Vg==
X-Forwarded-Encrypted: i=1;
 AL+hErGHIW2JoTLqUGXtGAyzsmXsd3M08synj97josTD1kbkAR2uS/dEcs4qolg4R9lhX0zhPlKwcTUN4Cg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGbEFwQGTNEE6c8hvl6PtMehKSYQNxgNMlPNJTy3R7mCTHHnMgM
 kWVrjc/GD3id6Hl2KGCNtfEc2Qpy0TcQ6NzwYGfvsUBA2QvqLL9za6L3LOxtpgdRBMMxfFT1Ep0
 su8izV7vOOsZkWUiMxxiZZvekmFoPf/4=
X-Gm-Gg: AZFdTZct/8tio/0KBx72HvZhtujOp0nHeRwgex/lFNchiTANDWSbUAqfae+AM3paXfT
 TCvRN7cmt0MeH8WjTf1QL8UFTVc+iFZmSx/N42Y9Vqem1YX91Qc+4vDeug1i0JhC+9LZpM0l/Rs
 kFrKPPiet9QZOdta+eOVXVooMfAS3oKOA2CFGVJ6AwihQIbKAg9McGCb05lJeLWa18848Bf4B03
 9TfiC9NcLVFnO+S8gm340zwnjFadpqoCEFn4cmDLvFGo616bSYm/GkQOaAPRoamRWFT/W5vKuFv
 0TtmRYon87LB2M4kbQE727p1ZX8en0WrnK/gEaJFJn316tEHkuIKlX93ATPzGKC77KqUTy5ssYV
 UFumW6tL3Dlu+BW/So/2ZtOEyu+7hXqqiEFiAbAeRuxVe60EUhTO6/tLX7pRBDzH6V7k0uREwr/
 5ex23r+V68ipVgfzU=
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id
 5b1f17b1804b1-4bdcf8bfb46mr373927675e9.14.1798594162914; Tue, 29 Dec 2026
 17:29:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
 <20261227190710.877490-3-gyula.sbk@gmail.com>
 <sashiko-outbox-289771@kernel.org>
 <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
 <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
 <CADpv5=26Hx=XU20n79o2ABtzLQ6SfC-T9OQ--EibFV52MH_qOg@mail.gmail.com>
 <e30f880c8dfc96a0603ea4dbbb0e9de647bea3c3.camel@gmail.com>
In-Reply-To: <e30f880c8dfc96a0603ea4dbbb0e9de647bea3c3.camel@gmail.com>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Wed, 30 Dec 2026 02:29:10 +0100
X-Gm-Features: Aa3M54qwjpdBQc1FMst7a1OtPtE3IXiYJLSi6wcZ4yJKGe3-54SpF8bC5ea9eww
Message-ID: <CADpv5=3AzMaOv+sywV99Q=VXC69-vGWxd7Zm5jTew_EWdKH=WA@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
To: =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Kent Russell <kent.russell@amd.com>, Mukul Joshi <mukul.joshi@amd.com>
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 2:04 AM Timur Krist=C3=B3f wrote:
> Could offer more information on why it "cannot be properly supported"?

I don't know, sorry. The reviews on amd-gfx don't give a reason either:
https://lists.freedesktop.org/archives/amd-gfx/2026-November/158054.html

Adding Kent and Mukul, who wrote and reviewed that patch. Could one of
you say more? Thanks
