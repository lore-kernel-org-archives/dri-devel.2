Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B1C606A322
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LLmA6YSs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46C2B10E489;
	Mon,  7 Dec 2026 01:59:38 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9212510E48A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 01:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796608770;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
 b=LLmA6YSsfarm6c9QuLvZ0k7O9NjQpP6o/7MB6qno6UY0QTvl48RMj1lMRRm5mdToTZcEXT
 tBcu1iwb9X/2z7FiF+NxDPOyLmTbQHbDBeB5C/vDbVlgwB0CkhxEBHGc5kqsXRH4i6e52A
 i7yXczS0cqpgpL8FwpNfQa0ok7KuzzU=
X-MC-Rep: binary re single
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com
 [74.125.82.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-81-E9yNvJPmMHu80OOxNLKxyw-1; Mon, 7 Dec 2026 01:59:27 +0000
X-MC-Unique: E9yNvJPmMHu80OOxNLKxyw-1
X-Mimecast-MFC-AGG-ID: E9yNvJPmMHu80OOxNLKxyw_1796608766
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-139b62317d0so9390498c88.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 17:59:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796608766; x=1797213566;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
 b=kTJVtVsGWeJaHeyZk9rX/lc1kdyWLkh2GgndDtWZ79Ht+6UR44LCOijz64IzC7LAfm
 py8nnVF5bBfH9g3w0XVXKrAYx/kNbzP9EQskO5azis6oyhflD1hdXF8+oqrSFsMUU0yC
 GwoN0R7/ZrxmxP1HWC3G/GV/OcPWQx6FBw0QQiYWuqtvZcrDs4CxOpZoqv+9W6yx8MNw
 Id0V1VJWrlgjlwBNoD6B+NofecMQGRYoy9iJ0lXLfVfooT4mAge9tSgoIYLWZL7assQN
 hdBGrf3jCkN3MEfm+VprVyl4wqgJfNIoT2/UpBgX4bmRQHkwdNIDN6kyDh7OhIGENbHN
 GEyw==
X-Forwarded-Encrypted: i=1;
 AL+hErFaHAu/qCmbLzChnP+NY/6JXUV3hrFrO2lIRPjplhRqkjWqxVRD34WTsRbv7j+8nF3aNtCxRr1Vpoc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Vn+HjHXXuMELgJURdvypzzHlUvV+r8rh4tjmtnHMQJeusOq2s
 hzpfVSfQWL0fG23ZGHo5bCu2utT0JSmPAMtgSex/ovZWJOc2OY6T85jKmfCTyxdYcMw4OaIiBVf
 PAHKZnxHjjxET4x99dcOjL66MUbFKgDP6NZQ8aud5taFkddKp+G6qDU9h0QRz9zC26NG+jNDOeW
 Ev6XNrmwu8m+kznp/+AtdEp9qsF7QVmz/wR8sL/W40UWqM
X-Gm-Gg: AZFdTZcLJ/zcX3G149PqUVSEKFXn1oXm1wfbyFRWHYm40FDEOmy5SF7O71+kuOvutIu
 JAVI2g4yHyphHVJ4OQNSSv7WRwCAnrkliMUvoDJ5+JlkiLN2UcQ4Lb+ypSPkHA4+LxwF9wbzoc5
 T2XmXOeliCLU0TF8M4CfJDWfqg3TBjqqf9B3yHbPxbGG1eox9y5x8gKOVvE3jp7H85Yaiwo8KOn
 wWISdJh7XSsljB2
X-Received: by 2002:a05:7022:b150:10b0:1b5:c3a5:3e6 with SMTP id
 a92af1059eb24-1b5d6fd1b65mr9465262c88.0.1796608765853; 
 Sun, 06 Dec 2026 17:59:25 -0800 (PST)
X-Received: by 2002:a05:7022:b150:10b0:1b5:c3a5:3e6 with SMTP id
 a92af1059eb24-1b5d6fd1b65mr9465235c88.0.1796608765422; Sun, 06 Dec 2026
 17:59:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de>
 <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
In-Reply-To: <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
From: David Airlie <airlied@redhat.com>
Date: Mon, 7 Dec 2026 11:59:14 +1000
X-Gm-Features: Aa3M54rtSfiB1htb0IvxJaB4vZsAfGIMG8JVtxFW6WWAo8DTXp1BaCT67UJ22gY
Message-ID: <CAMwc25pJqDz5fn=zumNfFCzYfGRAKHK7JRMU_+Gfep4w6xmc7w@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau/gsp: skip address-only I2C starts with MOT on
 GSP-RM
To: Joe Finzel <joe@sudmix.de>
Cc: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Ben Skeggs <bskeggs@nvidia.com>, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: _YEQYVcWIciPuIbgbHG6nWhvpENaBl4iNupA-zb-26w_1796608766
X-Mimecast-Originator: redhat.com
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 5, 2026 at 9:43=E2=80=AFPM Joe Finzel <joe@sudmix.de> wrote:
>
> Hi,
>
> gentle ping on this one. It still applies to drm-misc-next and mainline,
> and it has been running on my machine (RTX 3070 Ti, Dell AW2723DF) for
> the past month without problems. Happy to change or test anything if
> needed.

I applied this, does it affect needing this?

commit 06bb2e5c71e9983519929a8482bea89da6d80ad8
Author: Finn Zeruhn <fzeruhn@icloud.com>
Date:   Fri Oct 2 17:28:33 2026 -0400

    drm/dp: keep MOT set between messages when no_zero_sized is set

Dave.
