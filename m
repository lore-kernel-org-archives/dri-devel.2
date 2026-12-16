Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581D0606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S/WvQfE+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5CC010E731;
	Wed, 16 Dec 2026 07:06:58 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D07F610FDAA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:06:51 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so14991855e9.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 23:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797404810; x=1798009610; darn=lists.freedesktop.org;
 h=in-reply-to:from:content-language:references:cc:to:subject
 :user-agent:mime-version:date:message-id:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=q4jNtVCFFxwJdoIaK9ZOhmgYiWTUhDReIOuKPLlbTYQ=;
 b=S/WvQfE+YNh3gVOBBbY+MfD3qPhW6acGpdEip+4WVdTWnvCQnhzOt+jPu9OhHiHz9l
 Gkrjde42Xb3H7uxdPXk7QaoZxOduN0pHPkjQS55KWXZXffdriYC/GEoj0AClxBHNIml/
 a5dL4lJpoAoBLTaeWRJ0ruSTn/Z6GF05vDJ3JYVuVufOATUWFQVkhm9AtMcQPdSJ6Eds
 3ONdtX7u1lVFvRUV5hyH39LtUl0ivzJIXttD5GOlyAhooypnWyjMs5EpQl0b47d5zD6u
 2nqTJpFG1Y3pcphZ+7KtkvJj2IE7Wajk/UflUiGlCA5EIrT7JiUwKjzyKGzo1I+i8kjJ
 uMJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797404810; x=1798009610;
 h=in-reply-to:from:content-language:references:cc:to:subject
 :user-agent:mime-version:date:message-id:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q4jNtVCFFxwJdoIaK9ZOhmgYiWTUhDReIOuKPLlbTYQ=;
 b=E9FdeqM+6sRXpMd719hTDzfG/4SEG8+MFU6mdD9tIUQrXx7QirpicWAQQnNfIqs6H7
 Qu296Wc7tYSUvNBkLqp0wekzNepxYz6eCNSaqS43++sfulypmgI9xMiiz2XoibqiAE8/
 vzMKOCwGvLs794MvWmgkfNKhGW7j99peOs4jGICpjdw8hTqsrzb5zy3XSi4qWKO3P/9S
 awURW+MpLVwVQbdfwKXAdHeN3U6e0aU7kSektZyM/sj3ukz52kCap4wOjTL71221Nfti
 mf/3nmj0N1DPUM4EPjePLrcHUg9v/83SU0d725ED0Ue3crYU4Ckh71xJnPIMHqbXUcCE
 CpxA==
X-Forwarded-Encrypted: i=1;
 AL+hErHuknsZ6+oTJlzmE/ZsbGTUQymsTCS6kmEUCO1cW82IuKPlkF2saZIf1LonE5t1n8yWNl46EDN479c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uESXdvDPk0vt73zMvYtdvcjC0dTUOau2QtoIhTiaaYq0uu6E50b
 7aPxWzIY7805wNxcqYj9KoXKAwzwAQojB4RVYMk5hkaNfn+tqHb7EUY1
X-Gm-Gg: AZFdTZduJy1LGZgYHiRdAobr1MFTXO61FpPV33xSxmvrC7hcUBwDe9wVDqQoOxfXqxL
 rd8LYhETX/QltkU+jcfBUqT5szHb8H5ZVkXlhCHO1C+9MzVbvrWnbNbTEYxFpXeqzIHH6cH+8ND
 MCtyP7dkPCQ9EvJZ5Q8ENv0eLk8n3S4iVpkTfZvqIF2wcJO2Ktso+ny+5Qw54IF2H5sLrMZ4TOU
 o1r8et2A0SeZYcJTWqpx2dY9PtZQs6dBAlOZOYqiSh7HmBX6x051gc1tndiW4fH6tQ8Ut/627wC
 fw4+OnUbcBtcWBz8lBWzw62utKWQJAlzCETS4eOQKMga5m5Ef3jWr7oHpBdfsg6VZO7Spd3VKnh
 5vIaRd6eIpmMf7AlMrdzSnWTDyQVb5Xc9qzPraOQvSs6X++WZP+95SQhSzD5AFu6SZd04qWBGBb
 no9+t5jy+KzYX0AcR6Rs7QjztS7KOXc3TrH1OskbXLZPkjGY6QDH+oHQicMSsfe7GuifqK9Qb+I
 F40VcuXSBRgYmP1A9+8PxUmlCrNZNKANs1K16lum0oDE2YYEmCh5JIaFoumI9E9Kba5k3qy/Bps
 vmB2ZJ2pDpt4BSehC7kebbI53BVXAI7kJlwDSdcb5MhPhwkI6B+mQi3e2Ro=
X-Received: by 2002:a05:600c:524e:b0:4bd:8168:edab with SMTP id
 5b1f17b1804b1-4bd936aa3d9mr24780735e9.6.1797404809889; 
 Tue, 15 Dec 2026 23:06:49 -0800 (PST)
Received: from [192.168.66.19] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8c775a68sm111062545e9.9.2026.12.15.23.06.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 23:06:49 -0800 (PST)
Content-Type: multipart/alternative;
 boundary="------------nA5Bnmfbv6y75UdLHxWN0n5X"
Message-ID: <32e424ef-40ef-4b3d-b84b-f65892445187@gmail.com>
Date: Wed, 16 Dec 2026 08:06:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/vkms: stop the composer before the vblank state is
 released
To: Sidharth Saha <ssaha2000@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261209161551.560226-1-oaroraetimis@gmail.com>
 <51ca0c6e-a060-4073-ae65-df49ef58b3a7@gmail.com> <ayHAwJlPR6_obiKC@Oarora>
 <6c340ea9-e105-43e3-b38f-b4dc71f1fe87@gmail.com>
Content-Language: en-US
From: oaroraetimis <oaroraetimis@gmail.com>
In-Reply-To: <6c340ea9-e105-43e3-b38f-b4dc71f1fe87@gmail.com>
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
X-Spam-Status: No, score=-1.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------nA5Bnmfbv6y75UdLHxWN0n5X
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/16/26 6:09 AM, Sidharth Saha wrote:
> Thanks for the quick reply! Could you point me to the series you mean? 


[PATCH v2] drm/vkms: Keep composition enabled for concurrent users 
<https://lore.kernel.org/all/20261129210542.53757-1-tipreaditya@gmail.com/#r>*https://lore.kernel.org/all/20261129210542.53757-1-tipreaditya@gmail.com/*

*[PATCH v4 0/2] drm/vkms: give every composer user its own switch 
https://lore.kernel.org/all/20261119-composer-v4-0-5973fc9296ee@gmail.com/ 
<https://lore.kernel.org/all/20261119-composer-v4-0-5973fc9296ee@gmail.com/>*


> On 12/15/2026 3:45 PM, Oarora Etimis wrote:
>> We already have a similar series in the review queue --thank for your 
>> contribution!
>
--------------nA5Bnmfbv6y75UdLHxWN0n5X
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 12/16/26 6:09 AM, Sidharth Saha
      wrote:<br>
    </div>
    <blockquote type="cite"
      cite="mid:6c340ea9-e105-43e3-b38f-b4dc71f1fe87@gmail.com">Thanks
      for the quick reply! Could you point me to the series you mean? </blockquote>
    <p><br>
    </p>
    <p><a
href="https://lore.kernel.org/all/20261129210542.53757-1-tipreaditya@gmail.com/#r"
        id="t"
style="overflow-wrap: anywhere; font-size: 13px; font-family: monospace; background: rgb(0, 0, 0); color: rgb(102, 153, 255); text-decoration: none;">[PATCH
        v2] drm/vkms: Keep composition enabled for concurrent users </a><b
style="overflow-wrap: anywhere; font-size: 13px; font-family: monospace; background: rgb(0, 0, 0); color: rgb(204, 204, 204); white-space: pre-wrap;"><a class="moz-txt-link-freetext" href="https://lore.kernel.org/all/20261129210542.53757-1-tipreaditya@gmail.com/">https://lore.kernel.org/all/20261129210542.53757-1-tipreaditya@gmail.com/</a></b></p>
    <p><b
style="overflow-wrap: anywhere; font-size: 13px; font-family: monospace; background: rgb(0, 0, 0); color: rgb(204, 204, 204); white-space: pre-wrap;"><a
href="https://lore.kernel.org/all/20261119-composer-v4-0-5973fc9296ee@gmail.com/"
style="overflow-wrap: anywhere; font-size: 13px; font-family: monospace; background: rgb(0, 0, 0); color: rgb(102, 153, 255); text-decoration: none;">[PATCH v4 0/2] drm/vkms: give every composer user its own switch  https://lore.kernel.org/all/20261119-composer-v4-0-5973fc9296ee@gmail.com/</a></b></p>
    <p><br>
    </p>
    <blockquote type="cite"
      cite="mid:6c340ea9-e105-43e3-b38f-b4dc71f1fe87@gmail.com">On
      12/15/2026 3:45 PM, Oarora Etimis wrote:
      <br>
      <blockquote type="cite">We already have a similar series in the
        review queue --thank for your contribution!
        <br>
      </blockquote>
      <br>
    </blockquote>
  </body>
</html>

--------------nA5Bnmfbv6y75UdLHxWN0n5X--
