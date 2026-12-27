Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E421606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V17rDUAP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 781D810EA5A;
	Sun, 27 Dec 2026 17:19:55 +0000 (UTC)
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com
 [209.85.160.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CD0610E409
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 10:18:51 +0000 (UTC)
Received: by mail-qt1-f173.google.com with SMTP id
 d75a77b69052e-55ece5e9717so59883481cf.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 02:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798366731; x=1798971531; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AQj4jrwoC3tA06i3gWkGD1080rPOV3jQ0ytOvQLTEDo=;
 b=V17rDUAPZ3t4y6P45pgVXzIFYFFCxrBz2akCjmRUdySDt8jehvBwm0dRD5QbdN3u69
 5rob8wvIvdyUqK3ep8Ul8A3lETe2Vu2ahBbUK4wUAJRsFgplSEl7HXyeRgB1ZfScoSD8
 Tqs8ouBYz1TfUhp8HoqA2cn8NgHPSrmIdLAcI9StPbSAdV6hM0cMT3HG+zZOfxhq6izx
 vG+Gt6JlpoC/evAeCp/UJkbTz/fDd+3CC5uH97gfHtDogFe/VdfVDLR1ZzhQRqucoy4z
 B+jXRgrvgbAtB2YTUMi9ImxDYR1DQdmVhgabqOM2wMsA9Sb4h5K4oL0ddn0jG7r58Cs/
 i9KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798366731; x=1798971531;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AQj4jrwoC3tA06i3gWkGD1080rPOV3jQ0ytOvQLTEDo=;
 b=JILCseC3y7QwMuRSnUf9/CG4DHSrIHknvSexlMOm7qAoGAOAgsbOspJPJFIqIwJa+4
 IPdFHBcvO5v1UFz0Q4jGX7zPNKOFRTS+DWgyUNGRBAYTDnKxZm01kbSYZTKZxJf3UDDm
 eGz97HYLBqvZCH1tr6zP0oGEd0hCyzPC2cn0zKdit34uVll/g9uk4EWJo3oS/mJGBepW
 JdagB29cvzBSqM9fUVmDaugbUVspavJvDVkL4GDgIgJagFHC1Ye8RV6/mvMYVPc3/Zui
 y6hHtQ6zQmtc+MX0eKh3aXPII1b+wcquvqApNgsPPhkknU8cocRZE2MYmEFLBOV3ox5H
 6R8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFZvYDlVmolo8KtFBOvLG0zLgddrPLxwhwecUTA/a0T98qLzzlOIy9xxf66b4zvk/71I81dKbRd/eg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHd72pgqznmhpRsYopv6LTA4wp6xI3RHCdf1PhWzQtJ3mdafMBK
 9WOPXeE6FVa8lZ8SLeNREolWpCocAS/E6vjG7GhU0hOKBL0hLp45B3rejHMmD0Pl
X-Gm-Gg: AZFdTZfw7s6S6Lk5QHfwqMibuKu95VuO0/eXxMLo5YWu4/+RtGD8RCht1ohsmcLcM5M
 LL8Td8Ik1kAWORagQTgJ8H4+3oa9p7sbQRrOjwjggsAnX1S5AbTJwqVqQ+OCghdLHpQBrlWgSt7
 34JmSxIFktxUTYqFMMdYAKVeVeAd2usPevqzJiWipnE61M1FcQpKRax8wZ/PoklnRgjSJk/oC/Y
 maRJN0jHxTqsVHVu4QWFpGloUfVfqs1GjgLUI5QMZhJDnjJbDSSFk/K1enk8WqOowUxSoUUACbC
 vayoR+vrkgSjscxAl35z3ZAvkqS28r35LUaTROpAzhNIwYH2dcbCqsdoOcJ3cyviYA1Esk6lOsQ
 VdYPxhec7hzfyzQrhfbo9779wvPK+Ofg/xWpV70Pn0afV4RusNCoER17OUXtSzh8nwpeOadGDMQ
 DdrI+/F78RbPWd7jztjaFNCEC37CApeH6yxYLc29YelqRcAnzPNHTeoRn/H/PfxFbZXCYj4PWV3
 rVntj3GPafh2BzMrfEuYGLspVLoQN5XNk2Cly51zuhtXugmYoWlqxBD9cYVwZaFwxem+mdwzw0P
 CZALKtpShHTRjFUUhoFG2ZDtoaOj4udLaVod8/i+MtZAe9XF1RT26t7FAc06R17SNhEBY/S1FXA
 Zz3JjuZCq02dvtiK20JHLteccVHbcbyExTlbSZIRCn05Um+1ZqgE1dNlBxbyoL1QoURzEKxSN8u
 mHq0DNE/2dZFEwA/Qro6VVRIRsh/A7OZfDEYKPYgnQ7vjdtUvGQZr9yH3wR7Fck+ONBr649aYUL
 A==
X-Received: by 2002:a05:622a:1f05:b0:55e:2f20:a99d with SMTP id
 d75a77b69052e-5608cb0b209mr271655041cf.40.1798366730955; 
 Sun, 27 Dec 2026 02:18:50 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca.
 [137.175.139.47]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606e99ffffsm198113571cf.13.2026.12.27.02.18.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 27 Dec 2026 02:18:50 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <40146f98-e50d-4d56-ba55-4c2428ffa55f@gmail.com>
Date: Sun, 27 Dec 2026 05:18:19 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] drm/msm/gem: defer shared GPU VM teardown until
 last VMA user
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261204231058.699120-1-vlwwwwww@gmail.com>
 <20261204231058.699120-2-vlwwwwww@gmail.com>
Content-Language: en-US
In-Reply-To: <20261204231058.699120-2-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

I tested this patch on a Samsung Galaxy S5 (Adreno 330, 32-bit), backported
to 7.3.10 with a few unrelated local changes. It applied with offsets only.

The good part: normal use works. Opening and closing GL windows under
Hyprland gave no iova faults and no GPU hangs.

But some buffers leak when a submit races with the last close. My test has
5 workers sharing a DRM fd and submitting jobs that use a buffer, while
the main thread closes and sometimes reopens it. 867 rounds left 4 objects
behind. The count is stable when idle, and debugfs shows them with only one
reference, all fences signalled and the VMA still mapped:

  00020000: I  0 ( 1) 0001239c 00000000 00008192
     vmas: [gpu: vm=2504442c, 02afe000, mapped]

From reading the code, I think this is what happens (not traced):

  - the submit looks up the handle and takes a reference on the object
  - the last handle is closed, vma_ref drops to 0 and msm_gem_vma_put()
    tears down the VMA
  - the submit then locks and pins the object, which creates a new VMA

Nothing tears that VMA down any more, and it holds a reference on the
object. Not creating a VMA in the shared VM when vma_ref is 0, checked
under the object lock, stopped the leak in my own version of the fix: 738
rounds of the same test left nothing behind.

I can share the test program, and test a new version if you send one.

Thanks,
Olivier
